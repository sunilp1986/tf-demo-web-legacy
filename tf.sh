#!/usr/bin/env bash
# Run any Terraform version in Docker as linux/amd64 (old versions have no Apple Silicon build).
# Usage: ./tf.sh <terraform-version> <terraform args...>
#   ./tf.sh 0.11.14 init -verify-plugins=false
# Uses the AWS profile in $AWS_PROFILE (default: tfdemo).
set -euo pipefail
VERSION="$1"; shift
TTY=""; [ -t 0 ] && TTY="-it"
exec docker run --rm $TTY --platform linux/amd64 \
  -v "$PWD":/work -w /work \
  -v "$HOME/.aws":/root/.aws:ro \
  -e AWS_PROFILE="${AWS_PROFILE:-tfdemo}" \
  -e AWS_REGION="${AWS_REGION:-us-east-1}" \
  -e GIT_TERMINAL_PROMPT=0 \
  "hashicorp/terraform:${VERSION}" "$@"
