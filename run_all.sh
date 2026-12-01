#!/usr/bin/env sh

run_all () {
    for f in $2/*; do 
        echo $f;
        $1 $f | sed "s/\x0D/\n/g" | awk '{printf "\t%s\n", $1}'
    done
}


run_all "dyalogscript.bash" apl
run_all "lean --run" lean
