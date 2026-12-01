#!/bin/bash

cat day-01-input | sort | uniq -c | sort -r | head -n 3 | cut -f 3 -w | awk 'BEGIN {p=1} {p *= $1 } END { print p }'
