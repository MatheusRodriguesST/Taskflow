#!/usr/bin/env sh
set -eu
GRADLE_VERSION="8.13"
CACHE_ROOT="${GRADLE_USER_HOME:-$HOME/.gradle}/taskflow-distributions"
INSTALL_DIR="$CACHE_ROOT/gradle-$GRADLE_VERSION"
GRADLE_BIN="$INSTALL_DIR/gradle-$GRADLE_VERSION/bin/gradle"
if [ ! -x "$GRADLE_BIN" ]; then
  mkdir -p "$CACHE_ROOT"
  ZIP="$CACHE_ROOT/gradle-$GRADLE_VERSION-bin.zip"
  if [ ! -f "$ZIP" ]; then
    echo "Baixando Gradle $GRADLE_VERSION..."
    if command -v curl >/dev/null 2>&1; then
      curl -fL "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip" -o "$ZIP"
    else
      wget -O "$ZIP" "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip"
    fi
  fi
  mkdir -p "$INSTALL_DIR"
  if command -v unzip >/dev/null 2>&1; then
    unzip -q -o "$ZIP" -d "$INSTALL_DIR"
  else
    echo "Instale o utilitário unzip para concluir a configuração do Gradle." >&2
    exit 1
  fi
fi
exec "$GRADLE_BIN" "$@"
