#!/bin/bash

set -e -u

wrapperJarPath="$PWD/.mvn/wrapper/maven-wrapper.jar"
mkdir -p "$(dirname "$wrapperJarPath")"
wrapperUrl=""
while IFS="=" read -r key value; do
  case "$key" in wrapperUrl)
    wrapperUrl="${value-}"
    break
    ;;
  esac
done <"$PWD/.mvn/wrapper/maven-wrapper.properties"

curl --silent --show-error --fail --location "$wrapperUrl" --output "$wrapperJarPath"

wrapperSha256Sum=""
while IFS="=" read -r key value; do
  case "$key" in wrapperSha256Sum)
    wrapperSha256Sum="${value-}"
    break
    ;;
  esac
done <"$PWD/.mvn/wrapper/maven-wrapper.properties"

if [ -n "$wrapperSha256Sum" ]; then
  if ! echo "$wrapperSha256Sum  $wrapperJarPath" | sha256sum -c - >/dev/null 2>&1; then
    echo "Wrapper SHA-256 validation failed." >&2
    exit 1
  fi
fi

exec java ${MAVEN_OPTS:-} -classpath "$wrapperJarPath" org.apache.maven.wrapper.MavenWrapperMain "$@"
