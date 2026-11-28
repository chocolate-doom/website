#!/usr/bin/env bash
#
# Hacky script to generate symlink thumbnails for a dev setup. If you're
# working on a local checkout of the site this is helpful.

rm -rf thumbs
mkdir thumbs thumbs/icons
for d in images/*; do
    ln -s ../$d ${d/images/thumbs}
    ln -s ../../$d ${d/images/thumbs\/icons}
done
