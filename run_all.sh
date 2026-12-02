#!/usr/bin/env sh

run_all () {
    for f in $2/*; do 
        echo $f;
        $1 $f | sed "s/\x0D/\n/g" | awk '{printf "\t%s\n", $1}'
    done
}

if [ $1 == "apl" ] || [ $# -eq 0 ]; then
    run_all "dyalogscript.bash" apl
fi

if [ $1 == "lean" ] || [ $# -eq 0 ]; then
    run_all "lean --run" lean
fi
