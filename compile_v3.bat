@echo off
setlocal EnableDelayedExpansion

:: ------------------------------------------------------------
:: Command-line override
:: Usage:
::   compile_script.bat "C:\full\path\to\manuscript.tex"
::   compile_script.bat "C:\full\path\to\manuscript.txt"
::
:: If a valid .tex or .txt file is provided, use it directly
:: and skip the automatic version-selection logic below.
:: ------------------------------------------------------------
if not "%~1"=="" (
    if /I not "%~x1"==".tex" if /I not "%~x1"==".txt" (
        echo Error: The supplied file must have a .tex or .txt extension.
        echo Supplied argument: "%~1"
        exit /b 1
    )

    if not exist "%~f1" (
        echo Error: The supplied file does not exist.
        echo Supplied argument: "%~f1"
        exit /b 1
    )

    set "TARGET_FILE=%~n1"
    set "TARGET_EXT=%~x1"

    :: Work from the source file's directory so relative paths
    :: used by LaTeX continue to resolve correctly.
    pushd "%~dp1"
    if errorlevel 1 (
        echo Error: Could not access the source directory:
        echo "%~dp1"
        exit /b 1
    )

    echo Using command-line source file:
    echo "%~f1"

    :: If the supplied file is .txt, create the corresponding .tex copy.
    if /I "!TARGET_EXT!"==".txt" (
        echo The supplied file has a .txt extension.
        echo Creating "!TARGET_FILE!.tex" from "!TARGET_FILE!.txt"...

        copy /Y "!TARGET_FILE!.txt" "!TARGET_FILE!.tex" >nul

        if errorlevel 1 (
            echo Error: Could not create "!TARGET_FILE!.tex".
            popd
            exit /b 1
        )

        echo Created "!TARGET_FILE!.tex" successfully.
    )

    set "TARGET_EXT=tex"
    goto :COMPILE
)

:: ------------------------------------------------------------
:: Automatic version-selection logic
:: ------------------------------------------------------------

:: Set the base filename here, without _vN or an extension
set "BASE_NAME=notes_carleman_transmission"
set "MAX_VER=-1"
set "TARGET_FILE="
set "TARGET_EXT="

:: Search both .tex and .txt files and determine the highest version.
:: If both extensions exist for the same version, prefer .tex.
for %%E in (tex txt) do (
    for %%F in ("%BASE_NAME%_v*.%%E") do (
        if exist "%%~fF" (
            set "FILENAME=%%~nF"

            :: Extract the string after _v
            set "VER_STR=!FILENAME:*_v=!"

            :: Verify that VER_STR contains digits only
            set "NON_NUMERIC="
            for /f "delims=0123456789" %%A in ("!VER_STR!") do (
                set "NON_NUMERIC=%%A"
            )

            if defined VER_STR if not defined NON_NUMERIC (
                if !VER_STR! GTR !MAX_VER! (
                    set "MAX_VER=!VER_STR!"
                    set "TARGET_FILE=%%~nF"
                    set "TARGET_EXT=%%E"
                ) else if !VER_STR! EQU !MAX_VER! if /I "%%E"=="tex" (
                    set "TARGET_FILE=%%~nF"
                    set "TARGET_EXT=tex"
                )
            )
        )
    )
)

:: Check whether a valid versioned file was found
if not defined TARGET_FILE (
    echo Error: No matching file found for either:
    echo   "%BASE_NAME%_v*.tex"
    echo   "%BASE_NAME%_v*.txt"
    echo Current directory: "%CD%"
    exit /b 1
)

echo Found highest version: !TARGET_FILE!.!TARGET_EXT! ^(Version !MAX_VER!^)

:: If the latest version exists only as .txt, create the corresponding .tex copy
if /I "!TARGET_EXT!"=="txt" (
    echo The latest version has a .txt extension.
    echo Creating "!TARGET_FILE!.tex" from "!TARGET_FILE!.txt"...

    copy /Y "!TARGET_FILE!.txt" "!TARGET_FILE!.tex" >nul

    if errorlevel 1 (
        echo Error: Could not create "!TARGET_FILE!.tex".
        exit /b 1
    )

    echo Created "!TARGET_FILE!.tex" successfully.
)

:: ------------------------------------------------------------
:: Common compilation stage
:: ------------------------------------------------------------
:COMPILE
echo Compiling "!TARGET_FILE!.tex"...

if not exist "build" mkdir "build"

pdflatex -interaction=nonstopmode --aux-directory=build "!TARGET_FILE!.tex"
if errorlevel 1 (
    echo Warning: The first pdflatex pass reported an error.
)

:: Determine the bibliography system from generated files.
if exist "build\!TARGET_FILE!.bcf" (
    echo Biber bibliography detected.
    biber --input-directory build --output-directory build "!TARGET_FILE!"
    if errorlevel 1 (
        echo Warning: Biber reported an error.
    )
) else (
    findstr /C:"\bibdata" "build\!TARGET_FILE!.aux" >nul 2>&1
    if not errorlevel 1 (
        echo BibTeX bibliography detected.
        bibtex "build\!TARGET_FILE!"
        if errorlevel 1 (
            echo Warning: BibTeX reported an error.
        )
    ) else (
        echo No bibliography processor is required.
    )
)

pdflatex -interaction=nonstopmode --aux-directory=build "!TARGET_FILE!.tex"
if errorlevel 1 (
    echo Warning: The second pdflatex pass reported an error.
)

pdflatex -interaction=nonstopmode --aux-directory=build "!TARGET_FILE!.tex"
if errorlevel 1 (
    echo Warning: The final pdflatex pass reported an error.
)

echo Compilation finished.

:: Return from pushd only when the command-line override was used.
if not "%~1"=="" popd

pause
endlocal
exit /b 0