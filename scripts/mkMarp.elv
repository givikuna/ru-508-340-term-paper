#!/usr/bin/env elvish

use os

var input  = presentation/slides.md
var theme  = presentation/theme.css
var output = presentation/slides.pdf

if (not (os:exists $input)) {
    echo 'error: '$input' not found — run this script from the repository root' >&2
    exit 1
}

if (not (os:exists $theme)) {
    echo 'error: '$theme' not found' >&2
    exit 1
}

echo 'Building '$input' -> '$output' (theme: '$theme')'

try {
    marp --pdf --theme $theme --output $output $input
} catch e {
    echo 'error: marp failed: '$e >&2
    exit 1
}

echo 'Wrote '$output
