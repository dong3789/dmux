#!/bin/bash
set -eo pipefail

cd "$(dirname "$0")/frontend"

echo "📦 Building dmux..."
cargo tauri build 2>&1 | tail -5

BUNDLE=src-tauri/target/release/bundle/macos/dmux.app
if [ ! -d "$BUNDLE" ]; then
  echo "❌ Build output not found: $BUNDLE" >&2
  exit 1
fi

echo "🚀 Installing to /Applications..."
rm -rf /Applications/dmux.app
cp -r "$BUNDLE" /Applications/

echo "✅ Done! Launch dmux from Spotlight or Launchpad."
