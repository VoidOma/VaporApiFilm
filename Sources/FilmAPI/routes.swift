import Vapor
import Fluent

func routes(_ app: Application) throws {
    app.get("api", "films") { req -> EventLoopFuture<[Film]> in
        Film.query(on: req.db).all()
    }

    app.post("api", "films") { req -> EventLoopFuture<Film> in
        let film = try req.content.decode(Film.self)
        return film.save(on: req.db).map { film }
    }
}
