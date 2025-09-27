//
//  FilmController.swift
//  FilmAPI
//
//  Created by admin on 26/09/2025.
//


import Vapor
import Fluent

struct FilmController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let films = routes.grouped("api", "films")
        films.get(use: index)
        films.post(use: create)
        films.get(":filmID", use: getById)
        films.delete(":filmID", use: delete)
    }
    
    func index(req: Request) async throws -> [Film] {
        try await Film.query(on: req.db).all()
    }
    
    func create(req: Request) async throws -> Film {
        let film = try req.content.decode(Film.self)
        try await film.save(on: req.db)
        return film
    }
    
    func getById(req: Request) async throws -> Film {
        guard let film = try await Film.find(req.parameters.get("filmID"), on: req.db) else {
            throw Abort(.notFound)
        }
        return film
    }
    
    func delete(req: Request) async throws -> HTTPStatus {
        guard let film = try await Film.find(req.parameters.get("filmID"), on: req.db) else {
            throw Abort(.notFound)
        }
        try await film.delete(on: req.db)
        return .noContent
    }
}
