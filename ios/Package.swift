// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "heif_converter",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "heif_converter", targets: ["heif_converter"])
    ],
    targets: [
        .target(
            name: "heif_converter",
            dependencies: [
                .target(name: "Flutter", condition: .when(platforms: [.iOS]))
            ],
            path: "Classes"
        ),
        .binaryTarget(
            name: "Flutter",
            path: "../../Flutter/Flutter.xcframework"
        )
    ]
)
