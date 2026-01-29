#!/bin/bash

set -ex

xcodebuild -create-xcframework \
           -library cmake-build-ios-device/Release-iphoneos/libjson-c.a \
           -headers cmake-build-ios-device/include \
           -library cmake-build-ios-simulator/Release-iphonesimulator/libjson-c.a \
           -headers cmake-build-ios-simulator/include \
           -output json-c.xcframework

zip -r -X json-c.xcframework.zip json-c.xcframework/
shasum -a 256 json-c.xcframework.zip > json-c.xcframework.zip.sha256sum