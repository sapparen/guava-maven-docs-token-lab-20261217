#!/bin/bash

set -e -u

source _util/util.sh

RELEASE_REF=master
INITIAL_REF="$(current_git_ref)"

git_checkout_ref "$RELEASE_REF"

./mvnw -ntp validate

git_checkout_ref "$INITIAL_REF"

echo "Lab docs update complete on $INITIAL_REF."
