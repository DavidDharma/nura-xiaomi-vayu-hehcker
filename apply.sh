#!/bin/sh
# Copy this overlay onto a pmaports checkout.
#   ./apply.sh [path/to/pmaports]   (default: pmbootstrap's aports dir)
#
# A package here replaces the one in pmaports. With a ".partial" file only
# its files are copied over the upstream package and the rest stays.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
dest=${1:-$(pmbootstrap config aports)}
[ -f "$dest/pmaports.cfg" ] || { echo "not a pmaports checkout: $dest" >&2; exit 1; }

for pkg in "$here"/device/*/*/ "$here"/temp/*/; do
	pkg=${pkg%/}
	rel=${pkg#"$here"/}
	[ -e "$pkg/APKBUILD" ] || continue
	if [ -e "$pkg/.partial" ]; then
		[ -d "$dest/$rel" ] || { echo "missing upstream package $rel" >&2; exit 1; }
		mode="overwrite files"
	else
		rm -rf "${dest:?}/$rel"
		mkdir -p "$dest/$rel"
		mode="replace"
	fi
	for f in "$pkg"/* ; do
		cp "$f" "$dest/$rel/"
	done
	echo "-> $rel ($mode)"
done
echo "applied onto $dest"
