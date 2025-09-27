//
//  CreateFilm.swift
//  FilmAPI
//
//  Created by admin on 26/09/2025.
//


import Vapor
import Fluent

struct CreateFilm: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("films")
            .id()
            .field("titre", .string, .required)
            .field("genre", .string)
            .field("duree", .int)
            .field("date_sortie", .string)
            .field("prix", .double, .required)
            .field("realisateur", .string)
            .create()
    }
    
    func revert(on database: Database) async throws {
        try await database.schema("films").delete()
    }
}
