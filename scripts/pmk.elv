#!/usr/bin/env elvish

if ?(mkMarp) {
    openSlides
} else {
    echo 'Build failed, not opening.' >&2
    exit 1
}
