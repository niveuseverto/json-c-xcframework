// swift-tools-version:5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(name: "json-c",
                      platforms: [.iOS(.v13)],
                      products: [
                        .library(name: "json-c", targets: ["json-c"]),
                      ],
                      targets: [
                        .binaryTarget(
                            name: "json-c",
                            url: "https://github.com/niveuseverto/json-c-xcframework/releases/download/0.18-d05ea48/json-c.xcframework.zip",
                            checksum: "32983508ec0d6cf15b26db2de8ff021d1f70250bbb60f8f7654d0f1e5a2e9c48"
                        )
                      ])
