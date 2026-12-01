#!/bin/bash
cd "$(dirname "$0")" || exit 1

MAVEN="https://repo1.maven.org/maven2"
LIBS=(
	"org/jetbrains/kotlinx/kotlinx-coroutines-core-jvm/1.10.2/kotlinx-coroutines-core-jvm-1.10.2.jar"
	"com/tylerthrailkill/helpers/pretty-print/2.0.2/pretty-print-2.0.2.jar"
)

mkdir -p target/lib
for tempLib in "${LIBS[@]}"; do
	tempFile="target/lib/$(basename "$tempLib")"
	if [ ! -f "$tempFile" ]; then
		echo "Downloading $(basename "$tempLib")..."
		curl -fsSL "$MAVEN/$tempLib" -o "$tempFile" || { rm -f "$tempFile"; exit 1; }
	fi
done
CLASSPATH_LIBS=$(printf "%s:" target/lib/*.jar)

if [ ! -f target/aoc2025.jar ] || [ -n "$(find src -name '*.kt' -newer target/aoc2025.jar)" ]; then
	echo "Compiling 2025..."
	kotlinc src -nowarn -cp "$CLASSPATH_LIBS" -include-runtime -d target/aoc2025.jar || exit 1
fi

java -cp "target/aoc2025.jar:$CLASSPATH_LIBS" TimingKt
