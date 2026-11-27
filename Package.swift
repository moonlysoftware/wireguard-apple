// swift-tools-version:5.9
// Moonly fork of https://github.com/WireGuard/wireguard-apple, branch moonly on tag 1.0.16-27: upstream's manifest declares
// tools 5.3 but uses .macOS(.v12), which current SwiftPM rejects. Differences from upstream: this manifest and
// one #include in Sources/WireGuardKitC/WireGuardKitC.h (marked "Moonly").
// libwg-go.a comes from `make wg-go` (repository root), which builds Sources/WireGuardKitGo.

import PackageDescription

let package = Package(
    name: "WireGuardKit",
    platforms: [.macOS(.v12)],
    products: [
        .library(name: "WireGuardKit", targets: ["WireGuardKit"])
    ],
    targets: [
        .target(name: "WireGuardKit", dependencies: ["WireGuardKitGo", "WireGuardKitC"]),
        .target(name: "WireGuardKitC", publicHeadersPath: "."),
        .target(
            name: "WireGuardKitGo",
            exclude: ["goruntime-boottime-over-monotonic.diff", "go.mod", "go.sum", "api-apple.go", "Makefile"],
            publicHeadersPath: ".",
            linkerSettings: [.linkedLibrary("wg-go")]
        )
    ]
)
