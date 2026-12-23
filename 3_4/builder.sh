#!/bin/sh

set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO=$1
DOCKERHUB_REPO=$2


DIR_NAME=$(basename "$GITHUB_REPO")

rm -rf "${DIR_NAME}"

echo "1.Downloads from GitHub"
git clone "https://github.com/${GITHUB_REPO}.git"

echo "2.Build a Dockerfile"
docker build -t "$DOCKERHUB_REPO" "./${DIR_NAME}"

echo "3.Login to DockerHub"
echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

echo "4.Publish to DockerHub"
docker push "$DOCKERHUB_REPO"

echo "Complete"
