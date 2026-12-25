#! /bin/bash

# check that the regired arguments are supplied:  dir to search, output file name
# throw error "--dir and --out arguments are required" if either is missing

while [[ $# -gt 0 ]]; do
    case "$1" in
        --dir|--out)
            if [[ -z "${2:-}" || "$2" == --* ]]; then
                echo "Error: $1 requires a value" >&2
                exit 1
            fi

            case "$1" in
                --dir) dir="$2" ;;
                --out) out="$2" ;;
            esac
            shift 2
            ;;
        *)
            echo "Error: Unknown argument: $1" >&2
            exit 1
            ;;
    esac
done

if [[ -z "$dir" || -z "$out" ]]; then
    echo "Error: --dir and --out arguments are required" >&2
    exit 1
fi

# echo "dir: ${dir}"
# echo "out: ${out}"

jdupes --json --size --recurse "${dir}" > "${out}"