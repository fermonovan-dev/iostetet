name: build-ipa
on:
  push:
    branches: [ main ]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Install dependencies
        run: |
          sudo apt-get update
          sudo apt-get install -y \
            git make clang lldb perl curl wget zip unzip \
            libssl-dev libplist-dev dpkg-dev ldid

      - name: Install Theos
        run: |
          export THEOS=$HOME/theos
          git clone --recursive https://github.com/theos/theos.git "$THEOS"
          git clone --depth 1 https://github.com/theos/sdks.git "$THEOS/sdks"
          echo "THEOS=$THEOS" >> "$GITHUB_ENV"
          echo "$THEOS/bin" >> "$GITHUB_PATH"

      - name: Build
        run: |
          make package

      - name: Package IPA
        run: |
          APP=$(find . -type d -name "DMApp.app" | head -n 1)
          if [ -z "$APP" ]; then
            echo "DMApp.app not found"
            find . -maxdepth 4 -type d
            exit 1
          fi
          rm -rf Payload DMApp.ipa
          mkdir -p Payload
          cp -R "$APP" Payload/
          zip -r DMApp.ipa Payload

      - name: Upload IPA
        uses: actions/upload-artifact@v4
        with:
          name: dm-app-ipa
          path: DMApp.ipa
