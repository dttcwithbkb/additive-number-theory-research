#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
export SOURCE_DATE_EPOCH=1798588800 FORCE_SOURCE_DATE=1 TZ=UTC
out=cache/build
mkdir -p "$out"
for run in 1 2
do
    pdflatex -interaction=nonstopmode -halt-on-error -file-line-error \
        -output-directory="$out" paper/segments.tex > "$out/pass-$run.txt" ||
        { tail -n 40 "$out/pass-$run.txt"; exit 1; }
done
if grep -E 'Warning:|Overfull|Undefined control sequence' "$out/segments.log"
then
    echo "Review the LaTeX log in $out." >&2
    exit 1
fi
cp "$out/segments.pdf" paper/segments.pdf
tail -n 2 "$out/pass-2.txt"
