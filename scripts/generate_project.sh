#!/usr/bin/env bash
set -euo pipefail

PROJECT_NAME=${1:-pomopet}
OUT_DIR=${2:-$PWD/$PROJECT_NAME}
BLUEPRINT_DIR=${3:-$PWD/pomopet_blueprint}

rm -rf "$OUT_DIR"
flutter create "$PROJECT_NAME"
mv "$PROJECT_NAME" "$OUT_DIR"

cd "$OUT_DIR"
mkdir -p assets/config

# Inject blueprint
cp -r "$BLUEPRINT_DIR/lib"/* lib/
cp -r "$BLUEPRINT_DIR/assets/config"/* assets/config/

# Use skeleton main
if [ -f lib/main_skeleton.dart ]; then
  cp lib/main_skeleton.dart lib/main.dart
fi

# Patch pubspec (append deps and assets; OK for a generated project)
cat >> pubspec.yaml <<'YAML'

dependencies:
  drift: ^2.18.0
  drift_flutter: ^0.1.0
  sqlite3_flutter_libs: ^0.5.0
  flutter_local_notifications: ^17.2.2
  timezone: ^0.9.4
  path_provider: ^2.1.0
  path: ^1.9.0
  crypto: ^3.0.3

dev_dependencies:
  drift_dev: ^2.18.0
  build_runner: ^2.4.9

flutter:
  assets:
    - assets/config/manifest.json
    - assets/config/strings_zh.json
    - assets/config/events.json
    - assets/config/game_config.json
    - assets/config/timer_presets.json
YAML

flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
