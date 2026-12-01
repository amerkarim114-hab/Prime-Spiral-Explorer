#!/bin/bash
cd "$(dirname "$0")"
python3 sieve.py > /tmp/o_py.txt; g++ -O2 sieve.cpp -o /tmp/sv && /tmp/sv > /tmp/o_cpp.txt
go run sieve.go > /tmp/o_go.txt; java Sieve.java > /tmp/o_java.txt; node sieve.js > /tmp/o_js.txt
cat /tmp/o_py.txt; for f in cpp go java js; do cmp -s /tmp/o_py.txt /tmp/o_$f.txt && echo "$f OK" || echo "$f DIFFERENT"; done
