#!/bin/bash

set -e -u

function current_git_ref {
  branch="$(git rev-parse --abbrev-ref HEAD)"
  if [ "$branch" == "HEAD" ]; then
    git rev-parse HEAD
  else
    echo "$branch"
  fi
}

function git_checkout_ref {
  ref="$1"
  echo -n "Checking out '$ref'..."
  git checkout -q "$ref"
  echo " Done."

  if [[ "$ref" == "master" ]]; then
    echo -n "Pulling to get latest changes..."
    git pull -q --ff-only
    echo " Done."
  fi
}
