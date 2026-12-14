
#!/usr/bin/env bash

set -euo pipefail

FLUTTER_VERSION="3.50.3"
FLUTTER_DIR="/tmp/flutter"

echo "Downloading Flutter ${FLUTTER_VERSION}..."

curl -fL \
  "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
  -o /tmp/flutter.tar.xz

echo "Extracting Flutter SDK..."

tar -xf /tmp/flutter.tar.xz -C /tmp

# Fix Git dubious ownership error in Vercel
echo "Configuring Git safe directory..."
git config --global --add safe.directory "${FLUTTER_DIR}"

export PATH="${FLUTTER_DIR}/bin:${PATH}"

echo "Flutter version:"
flutter --version

echo "Enabling Flutter Web..."
flutter config --enable-web

echo "Getting dependencies..."
flutter pub get

echo "Building production dashboard..."
flutter build web --release

echo "Flutter web build completed successfully!"
