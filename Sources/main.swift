//
//  main.swift
//  FilmAPI
//
//  Created by admin on 26/09/2025.
//


import Vapor

@main
struct Run {
    static func main() throws {
        var env = try Environment.detect()
        try LoggingSystem.bootstrap(from: &env)
        let app = Application(env)
        defer { app.shutdown() }
        try configure(app)
        try app.run() // Vapor écoute sur 0.0.0.0 par défaut si on met le hostname
    }
}
