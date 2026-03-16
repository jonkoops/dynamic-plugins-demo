#!/usr/bin/env bash
# Bundles @backstage-community/plugin-announcements (frontend + backend) as dynamic plugins for the Backstage demo app.
# Expects the community-plugins repo cloned at ../backstage-community-plugins
set -euo pipefail

OUTPUT_DIR="$(pwd)/dynamic-plugins-root"
WORKSPACE_DIR="../backstage-community-plugins/workspaces/announcements"

rm -rf "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR"

(cd "$WORKSPACE_DIR" && yarn workspaces foreach --all --parallel \
  --include '@backstage-community/plugin-announcements' \
  --include '@backstage-community/plugin-announcements-backend' \
  exec backstage-cli package bundle --output-destination "$OUTPUT_DIR")
