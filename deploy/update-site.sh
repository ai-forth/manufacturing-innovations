#!/bin/sh
set -eu

state_dir=/var/lib/manufacturing-innovations
repository_dir=$state_dir/repository.git
repository_url=https://github.com/ai-forth/manufacturing-innovations.git

[ -d "$repository_dir" ] || git init --bare --object-format=sha256 "$repository_dir"
git --git-dir="$repository_dir" fetch --depth=1 "$repository_url" main
commit=$(git --git-dir="$repository_dir" rev-parse FETCH_HEAD)

mkdir -p "$state_dir/releases"
release_dir=$state_dir/releases/$commit

if [ ! -d "$release_dir" ]; then
  temporary_dir=$(mktemp -d "$state_dir/releases/.new.XXXXXX")
  git --git-dir="$repository_dir" archive "$commit" | tar -x -C "$temporary_dir"
  test -s "$temporary_dir/index.html"
  chmod -R a+rX "$temporary_dir"
  mv "$temporary_dir" "$release_dir"
fi

ln -sfn "$release_dir" "$state_dir/current"
