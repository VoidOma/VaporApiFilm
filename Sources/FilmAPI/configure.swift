import Vapor
import Fluent
import FluentSQLiteDriver
import Leaf

public func configure(_ app: Application) throws {
    // Logging
    app.logger.logLevel = .debug

    // SQLite
    app.databases.use(.sqlite(.file("filmdb.sqlite")), as: .sqlite)

    // Migrations
    app.migrations.add(CreateFilm())

    // Exécuter les migrations automatiquement au démarrage
    try app.autoMigrate().wait()

    // Leaf
    app.views.use(.leaf)
    // Dans configure.swift, ajoute avant routes(app)
    app.http.server.configuration.port = 8080

    // Routes
    try routes(app)
}
