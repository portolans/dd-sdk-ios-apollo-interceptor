// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "DatadogApollo",
    platforms: [
        .iOS(.v17),
        .tvOS(.v17),
        .macOS(.v14),
        .watchOS(.v10)
    ],
    products: [
        .library(
            name: "DatadogApollo",
            targets: ["DatadogApollo"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/portolans/apollo-ios.git",
            branch: "dfed-release--1.23.0-websocket-replacement"
        )
    ],
    targets: [
        .target(
            name: "DatadogApollo",
            dependencies: [
                .product(name: "Apollo", package: "apollo-ios"),
                .product(name: "ApolloAPI", package: "apollo-ios")
            ]
        ),
        .testTarget(
            name: "DatadogApolloTests",
            dependencies: ["DatadogApollo"]
        )
    ]
)
