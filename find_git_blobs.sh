#!/bin/bash
git rev-list --objects --all | \
git cat-file --batch-check='%(objecttype) %(objectname) %(objectsize) %(rest)' | \
awk '$1 == "blob" {print $3" "$4}' | \
sort -n | \
tail -20
