// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "FilmAPI",
    platforms: [
       .macOS(.v13)
    ],
    dependencies: [
        // 💧 Vapor
        .package(url: "https://github.com/vapor/vapor.git", from: "4.115.0"),
        .package(url: "https://github.com/vapor/fluent.git", from: "4.9.0"),
        .package(url: "https://github.com/vapor/fluent-postgres-driver.git", from: "2.8.0"),
        .package(url: "https://github.com/vapor/leaf.git", from: "4.3.0"),
        .package(url: "https://github.com/apple/swift-nio.git", from: "2.65.0"),
        // Ajoute ceci dans dependencies
        .package(url: "https://github.com/vapor/fluent-sqlite-driver.git", from: "4.0.0"),

    ],
    targets: [
        .executableTarget(
            name: "FilmAPI",
            dependencies: [
                .product(name: "Fluent", package: "fluent"),
                .product(name: "FluentPostgresDriver", package: "fluent-postgres-driver"),
                .product(name: "Leaf", package: "leaf"),
                .product(name: "Vapor", package: "vapor"),
                .product(name: "NIOCore", package: "swift-nio"),
                .product(name: "NIOPosix", package: "swift-nio"),
                .product(name: "FluentSQLiteDriver", package: "fluent-sqlite-driver"),

                
            ],
            swiftSettings: [
                // ✅ active le futur feature ExistentialAny
                .enableUpcomingFeature("ExistentialAny"),
                // ⚡ supprime les warnings de data-race sur les modèles Fluent
                .unsafeFlags(["-disable-actor-data-race-checks"], .when(configuration: .debug))
            ]
        ),
        .testTarget(
            name: "FilmAPITests",
            dependencies: [
                .target(name: "FilmAPI"),
                .product(name: "VaporTesting", package: "vapor"),
            ],
            swiftSettings: [
                .enableUpcomingFeature("ExistentialAny"),
                .unsafeFlags(["-disable-actor-data-race-checks"], .when(configuration: .debug))
            ]
        )
    ]
)
