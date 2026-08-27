#!/bin/sh
# Rebuilds polar-brand-assets.zip, the "Download all assets" file on the site.
# Run this after adding, removing, or re-exporting anything in assets/.
set -e
cd "$(dirname "$0")"
rm -f polar-brand-assets.zip
zip -r -X -q polar-brand-assets.zip assets -x '.DS_Store' -x '**/.DS_Store'
echo "Wrote polar-brand-assets.zip ($(du -h polar-brand-assets.zip | cut -f1))"
