import Vapor
import Fluent

final class Film: Model, Content, @unchecked Sendable {
    static let schema = "films"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "titre")
    var titre: String
    
    @OptionalField(key: "genre")
    var genre: String?
    
    @OptionalField(key: "duree")
    var duree: Int?
    
    @OptionalField(key: "date_sortie")
    var dateSortie: String?
    
    @Field(key: "prix")
    var prix: Double
    
    @OptionalField(key: "realisateur")
    var realisateur: String?
    
    init() {}
    
    init(
        id: UUID? = nil,
        titre: String,
        genre: String? = nil,
        duree: Int? = nil,
        dateSortie: String? = nil,
        prix: Double,
        realisateur: String? = nil
    ) {
        self.id = id
        self.titre = titre
        self.genre = genre
        self.duree = duree
        self.dateSortie = dateSortie
        self.prix = prix
        self.realisateur = realisateur
    }
}
