#!/usr/bin/env elvish

use os

var pdf = presentation/slides.pdf

if (not (os:exists $pdf)) {
    echo 'error: '$pdf' not found — run scripts/mkMarp.elv first' >&2
    exit 1
}

var url = 'file://'$pwd/$pdf

echo 'Opening '$pdf' in Chromium'

try {
    chromium --new-window $url
} catch e {
    echo 'error: could not launch chromium: '$e >&2
    exit 1
}
