# Pomopet CI APK builder

This package provides a GitHub Actions workflow to build an Android debug APK for Pomopet without requiring local Flutter installation.

## How to use
1. Create a new GitHub repo and push this folder contents.
2. Run the workflow "Build Android APK" in GitHub Actions.
3. Download the artifact `pomopet-debug-apk`.

Note: the workflow generates a Flutter project, injects `pomopet_blueprint`, and builds `app-debug.apk`.
