import Foundation

/// The shelves in the Shop.
enum ShopCategory: String, CaseIterable, Identifiable {
    case hats, glasses, bandanas, back, shoes, toys

    var id: String { rawValue }

    var title: String {
        switch self {
        case .hats: "Hats"
        case .glasses: "Glasses"
        case .bandanas: "Neck"
        case .back: "Back"
        case .shoes: "Shoes"
        case .toys: "Toys"
        }
    }

    var icon: String {
        switch self {
        case .hats: "crown.fill"
        case .glasses: "eyeglasses"
        case .bandanas: "triangle.fill"
        case .back: "wind"
        case .shoes: "shoeprints.fill"
        case .toys: "tennisball.fill"
        }
    }
}

/// Everything the pup can wear or play with. Bought with bones; the pup wears one of each kind.
/// Raw values are saved, so never rename a case.
enum ShopItem: String, CaseIterable, Identifiable, Codable {
    case partyHat, cap, beanie, bucketHat, flowerCrown, headphones, wizardHat, crown
    case roundGlasses, squareGlasses, heartGlasses, aviators, starSunglasses
    case redBandana, skyBandana, starBandana, bowTie, cozyScarf, goldMedal
    case heroCape, butterflyWings, jetpack
    case sneakers, highTops, rainBoots
    case tennisBall, soccerBall, basketball, squeakyBone, frisbee, rubberDuck, gameController, skateboard, teddy

    var id: String { rawValue }

    var category: ShopCategory {
        switch self {
        case .partyHat, .cap, .beanie, .bucketHat, .flowerCrown, .headphones, .wizardHat, .crown: .hats
        case .roundGlasses, .squareGlasses, .heartGlasses, .aviators, .starSunglasses: .glasses
        case .redBandana, .skyBandana, .starBandana, .bowTie, .cozyScarf, .goldMedal: .bandanas
        case .heroCape, .butterflyWings, .jetpack: .back
        case .sneakers, .highTops, .rainBoots: .shoes
        case .tennisBall, .soccerBall, .basketball, .squeakyBone, .frisbee, .rubberDuck, .gameController,
             .skateboard, .teddy: .toys
        }
    }

    var name: String {
        switch self {
        case .partyHat: "Party hat"
        case .cap: "Sky cap"
        case .beanie: "Cozy beanie"
        case .bucketHat: "Bucket hat"
        case .flowerCrown: "Flower crown"
        case .headphones: "Headphones"
        case .wizardHat: "Wizard hat"
        case .crown: "Gold crown"
        case .roundGlasses: "Round glasses"
        case .squareGlasses: "Square glasses"
        case .heartGlasses: "Heart glasses"
        case .aviators: "Cool shades"
        case .starSunglasses: "Star shades"
        case .redBandana: "Polka-dot bandana"
        case .skyBandana: "Stripy bandana"
        case .starBandana: "Star bandana"
        case .bowTie: "Bow tie"
        case .cozyScarf: "Cozy scarf"
        case .goldMedal: "Gold medal"
        case .heroCape: "Hero cape"
        case .butterflyWings: "Butterfly wings"
        case .jetpack: "Jetpack"
        case .sneakers: "Sneakers"
        case .highTops: "High-tops"
        case .rainBoots: "Rain boots"
        case .tennisBall: "Tennis ball"
        case .soccerBall: "Soccer ball"
        case .basketball: "Basketball"
        case .squeakyBone: "Squeaky bone"
        case .frisbee: "Frisbee"
        case .rubberDuck: "Rubber duck"
        case .gameController: "Game controller"
        case .skateboard: "Skateboard"
        case .teddy: "Teddy bear"
        }
    }

    /// Price in bones.
    var price: Int {
        switch self {
        case .tennisBall: 5
        case .redBandana, .skyBandana, .soccerBall, .basketball: 6
        case .squeakyBone: 7
        case .partyHat, .frisbee, .bowTie: 8
        case .starBandana, .rubberDuck: 9
        case .beanie, .roundGlasses, .cozyScarf: 10
        case .cap, .heartGlasses, .bucketHat, .squareGlasses, .sneakers: 12
        case .flowerCrown, .rainBoots: 14
        case .starSunglasses, .teddy, .highTops: 15
        case .aviators, .gameController: 16
        case .headphones, .heroCape, .skateboard: 18
        case .wizardHat, .goldMedal: 20
        case .butterflyWings: 22
        case .crown: 25
        case .jetpack: 30
        }
    }

    static func items(in category: ShopCategory) -> [ShopItem] {
        allCases.filter { $0.category == category }
    }
}

/// What the pup is wearing right now: at most one item of each kind.
struct Outfit: Equatable {
    var hat: ShopItem?
    var bandana: ShopItem?
    var glasses: ShopItem?
    var back: ShopItem?
    var shoes: ShopItem?
    var toy: ShopItem?

    static let none = Outfit()

    init(hat: ShopItem? = nil, bandana: ShopItem? = nil, glasses: ShopItem? = nil,
         back: ShopItem? = nil, shoes: ShopItem? = nil, toy: ShopItem? = nil) {
        self.hat = hat
        self.bandana = bandana
        self.glasses = glasses
        self.back = back
        self.shoes = shoes
        self.toy = toy
    }

    init(ids: [String]) {
        self.init()
        for item in ids.compactMap(ShopItem.init(rawValue:)) { self = wearing(item) }
    }

    /// This outfit with `item` put on (replacing anything of the same kind).
    func wearing(_ item: ShopItem) -> Outfit {
        var o = self
        switch item.category {
        case .hats: o.hat = item
        case .bandanas: o.bandana = item
        case .glasses: o.glasses = item
        case .back: o.back = item
        case .shoes: o.shoes = item
        case .toys: o.toy = item
        }
        return o
    }

    var items: [ShopItem] { [hat, bandana, glasses, back, shoes, toy].compactMap { $0 } }
}

enum BuyResult: Equatable {
    case bought
    case needsBones
    case alreadyOwned
}
