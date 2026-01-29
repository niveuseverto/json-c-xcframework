#!/bin/bash

set -ex

echo Building for iOS devices

mkdir -p cmake-build-ios-device
cd cmake-build-ios-device

cmake ../json-c -DCMAKE_WARN_DEPRECATED=OFF \
                -DPLATFORM=OS64 \
                -DCMAKE_TOOLCHAIN_FILE=../ios-cmake/ios.toolchain.cmake \
                -DCMAKE_OSX_DEPLOYMENT_TARGET="13.0" \
                -G Xcode

xcodebuild build -project json-c.xcodeproj -scheme json-c-static \
                 -destination "generic/platform=iOS" \
                 -configuration "Release" \
                 BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
                 OTHER_CFLAGS="-Wno-shorten-64-to-32"

mkdir -p include
cp -v *.h include/
cp -v ../json-c/*.h include/

cd ..

echo Building for iOS simulator

mkdir -p cmake-build-ios-simulator
cd cmake-build-ios-simulator

cmake ../json-c -DCMAKE_WARN_DEPRECATED=OFF \
                -DPLATFORM=SIMULATOR64COMBINED \
                -DCMAKE_TOOLCHAIN_FILE=../ios-cmake/ios.toolchain.cmake \
                -DCMAKE_OSX_DEPLOYMENT_TARGET="13.0" \
                -DCMAKE_IOS_ARCHS="arm64;x86_64" \
                -G Xcode

xcodebuild build -project json-c.xcodeproj -scheme json-c-static \
                 -destination "generic/platform=iOS Simulator" \
                 -configuration "Release" \
                 BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
                 OTHER_CFLAGS="-Wno-shorten-64-to-32"

mkdir -p include
cp -v *.h include/
cp -v ../json-c/*.h include/
