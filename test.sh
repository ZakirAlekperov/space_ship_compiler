#!/bin/bash
assert(){
    expected="$1"
    input="$2"

    ./spaceship "$input" > tmp.s || exit
    gcc -static -0 tmp tmp.s
    ./tmp
    actual="$?"

    if [ "$actual" = "$expected" ]; then
        echo "$input => $actual"
    else
        echo "$input => $expected expected, but got $actual"
        exit 1
    f1
}

assert 0 0
assert 42 42

echo OK