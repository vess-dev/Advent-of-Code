@echo off
setlocal
pushd "%~dp0"

set MAVEN=https://repo1.maven.org/maven2
if not exist target\lib mkdir target\lib

if not exist target\lib\kotlinx-coroutines-core-jvm-1.10.2.jar (
	echo Downloading kotlinx-coroutines-core-jvm-1.10.2.jar...
	curl -fsSL %MAVEN%/org/jetbrains/kotlinx/kotlinx-coroutines-core-jvm/1.10.2/kotlinx-coroutines-core-jvm-1.10.2.jar -o target\lib\kotlinx-coroutines-core-jvm-1.10.2.jar || goto :end
)
if not exist target\lib\pretty-print-2.0.2.jar (
	echo Downloading pretty-print-2.0.2.jar...
	curl -fsSL %MAVEN%/com/tylerthrailkill/helpers/pretty-print/2.0.2/pretty-print-2.0.2.jar -o target\lib\pretty-print-2.0.2.jar || goto :end
)

echo Compiling 2025...
call kotlinc src -nowarn -cp "target\lib\*" -include-runtime -d target\aoc2025.jar || goto :end

java -cp "target\aoc2025.jar;target\lib\*" TimingKt

:end
popd
endlocal
