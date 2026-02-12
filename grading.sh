#!/bin/bash

while read -r wustl_key; do
    repo_url="https://github.com/CSE2307SP26/${wustl_key}.git"
    repo_dir="${wustl_key}"

    git clone "$repo_url"
    cd "$repo_dir" 

    git checkout cipher
    last_acceptable_commit=$(git log --before="2026-02-12 10:00:00" --format="%H" -n 1)

    if [ -z "$last_acceptable_commit" ]; then
        echo "$wustl_key: 0"
        cd ..
        continue
        
    fi

    git checkout "$last_acceptable_commit"

    javac Cipher.java
    if [ $? -ne 0 ]; then
        echo "$wustl_key: 0"
        cd ..
        continue
        
    fi

    java Cipher
    if [ $? -ne 0 ]; then
        echo "$wustl_key: 0"
        cd ..
        continue
        
    fi

    if [ ! -f "$2" ]; then
        echo "$wustl_key: 0"
        cd .. 
        continue
    fi

    if diff -q "$2" "$1"; then
        echo "$wustl_key: 1"
    else
        echo "$wustl_key: 0"
    fi

    cd .. 

done < student_keys.txt

    



    








    