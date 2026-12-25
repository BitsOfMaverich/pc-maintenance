#!/bin/bash

jq -r '
    ["group", "filePath", "size", "extension"],
    (
        .matchSets
        | to_entries[]
        | (.key + 1) as $group
        | .value.fileSize as $size
        | .value.fileList[]
        | (.filePath | split("/") | last | match("\\.[^.]*$")? | .string // "") as $ext
        | [$group, .filePath, $size, $ext]
    )
    | @csv
' "$1" > "$1.parsed.csv"