#!/usr/bin/env sh

for f in lean/*; do 
    echo $f;
    lean --run $f | awk '{printf "\t%s\n", $1}'
done

