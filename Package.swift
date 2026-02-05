// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package: Package = Package(
    name: "2026-Spring-UAF-CS202/hw-01-part-d-anatevka-xD",

    platforms: [.macOS(.v13)], // Ignored on Linux and Windows
    
    products: [ .library(name: "rockPaperScissors",
                         targets: ["rockPaperScissors"])],
    
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.7.0"),
    ],
    
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
      .target(name: "rockPaperScissors"),
      
      .executableTarget(
            name: "partD",
            dependencies: [
              .target(name: "rockPaperScissors"),
              .product(name: "ArgumentParser",
                       package: "swift-argument-parser"),
            ]
        ),
    ]
)
