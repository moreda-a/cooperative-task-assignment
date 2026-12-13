#!/bin/sh
# Run the smallest benchmark in isolation with the six default reward models.
set -eu
cd "$(dirname "$0")/../prima2019"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
mkdir -p "$work/classes" "$work/input/testcase/prima"
javac -encoding UTF-8 -d "$work/classes" src/*/*.java
cp input/testcase/prima/MP52-1.txt "$work/input/testcase/prima/"
# The batch reader consumes one extra token after the last requested file.
cat > "$work/input/configuration.txt" <<'CONFIG'
1
false
false
false
true
true true true true true true
PRIMA
MP52-1.txt
false
MP52-1.txt
CONFIG
cd "$work"
java -Xmx512m -cp classes main.PrimaMain > result.txt
cat result.txt
for model in 1 2 3 4 5 6
do
    grep -q "^ModelNUmber: $model .*Ratio: .*Depth: " result.txt || exit 1
done
if grep -Eq 'NaN|Infinity' result.txt
then
    exit 1
fi
