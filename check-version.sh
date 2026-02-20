#!/bin/bash

OUTPUT="compiler_versions.txt"
> $OUTPUT

check() {
  echo -e "\n===== $1 =====" >> $OUTPUT
  $2 --version >> $OUTPUT 2>&1 || echo "Not installed" >> $OUTPUT
}

check "GCC" gcc
check "G++" g++
check "Python3" python3
check "Node" node
check "NPM" npm
check "TypeScript" tsc
check "Rust" rustc
check "Cargo" cargo
check "Java" java
check "Javac" javac
check ".NET" dotnet
check "PHP" php

echo 2>&1 >> $OUTPUT
go version >> $OUTPUT 2>&1 || echo "Not installed" >> $OUTPUT
echo 2>&1 >> $OUTPUT
clang-18 --version >> $OUTPUT 2>&1 || echo "Not installed" >> $OUTPUT
echo 2>&1 >> $OUTPUT
clang++-18 --version >> $OUTPUT 2>&1 || echo "Not installed" >> $OUTPUT
echo 2>&1 >> $OUTPUT
dotnet --list-sdks >> $OUTPUT 2>&1 || echo "Not installed" >> $OUTPUT

echo -e "\nDone. Saved to $OUTPUT"
