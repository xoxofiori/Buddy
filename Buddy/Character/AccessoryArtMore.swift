import SwiftUI

// The newer Shop items, drawn on the same 600 × 800 art canvas as the pup's parts.
// Where they sit (art pixels): head top ≈ y 92, eyes at (246, 198) / (354, 198),
// neck ≈ y 390, body 196–404 across, paws centered (258, 724) / (342, 724),
// shoulders (226, 428) / (374, 428). See CHARACTER.md and the SVGs in BuddyCharacter/svg.

/// Hats, neckwear, back items and shoes added after the first Shop.
struct MoreAccessoryArt: View {
    let item: ShopItem

    var body: some View {
        ZStack(alignment: .topLeading) {
            art
        }
        .frame(width: 600, height: 800, alignment: .topLeading)
    }

    private static let lavenderDeep = Color(hex: 0x9184D2)
    private static let leaf = Color.sprout.shade(-0.25)
    private static let pop = Color.black.opacity(0.12)

    @ViewBuilder
    private var art: some View {
        switch item {
        // MARK: Hats
        case .bucketHat:
            DomeShape()
                .fill(LinearGradient(colors: [Color.sprout.shade(0.1), Color.sprout.shade(-0.12)],
                                     startPoint: .top, endPoint: .bottom))
                .frame(width: 230, height: 92)
                .position(x: 300, y: 88)
            Rectangle().fill(Color.sunny).frame(width: 232, height: 14).position(x: 300, y: 126)
            Ellipse()
                .fill(Color.sprout.shade(-0.18))
                .overlay(Ellipse().stroke(Color.sprout.shade(-0.3), lineWidth: 3))
                .frame(width: 300, height: 40)
                .position(x: 300, y: 140)
                .shadow(color: Self.pop, radius: 0, x: 0, y: 3)

        case .flowerCrown:
            let spots: [CGPoint] = [CGPoint(x: 196, y: 150), CGPoint(x: 228, y: 122), CGPoint(x: 264, y: 106),
                                    CGPoint(x: 300, y: 101), CGPoint(x: 336, y: 106), CGPoint(x: 372, y: 122),
                                    CGPoint(x: 404, y: 150)]
            let colors: [Color] = [.coral, Color(hex: 0xB3A8E6), .paper, .sky, .coral, .paper, Color(hex: 0xB3A8E6)]
            ForEach(0..<6, id: \.self) { i in
                Ellipse().fill(Self.leaf).frame(width: 30, height: 14)
                    .rotationEffect(.degrees(Double(i - 3) * 14))
                    .position(x: (spots[i].x + spots[i + 1].x) / 2, y: (spots[i].y + spots[i + 1].y) / 2 + 4)
            }
            ForEach(0..<7, id: \.self) { i in
                Flower(petal: colors[i]).frame(width: 46, height: 46).position(spots[i])
            }

        case .headphones:
            Headband()
                .stroke(Color.deepTeal, style: StrokeStyle(lineWidth: 22, lineCap: .round))
            Headband()
                .stroke(Color.deepTeal.shade(0.25), style: StrokeStyle(lineWidth: 8, lineCap: .round))
            ForEach([150.0, 450.0], id: \.self) { x in
                RoundedRectangle(cornerRadius: 26)
                    .fill(LinearGradient(colors: [Color.coral.shade(0.12), Color.coral.shade(-0.12)],
                                         startPoint: .top, endPoint: .bottom))
                    .overlay(RoundedRectangle(cornerRadius: 18).fill(Color.coral.shade(-0.28)).padding(12))
                    .frame(width: 58, height: 96)
                    .position(x: x, y: 228)
                    .shadow(color: Self.pop, radius: 0, x: 0, y: 3)
            }

        case .wizardHat:
            ConeShape()
                .fill(LinearGradient(colors: [Self.lavenderDeep.shade(0.1), Self.lavenderDeep.shade(-0.2)],
                                     startPoint: .leading, endPoint: .trailing))
                .frame(width: 170, height: 125)
                .position(x: 300, y: 64)
            ForEach(0..<3, id: \.self) { i in
                StarShape().fill(Color.sunny).frame(width: 20, height: 20)
                    .position(x: [278, 318, 300][i], y: [96, 74, 40][i])
            }
            Ellipse()
                .fill(Self.lavenderDeep.shade(-0.25))
                .frame(width: 262, height: 36)
                .position(x: 300, y: 128)
                .shadow(color: Self.pop, radius: 0, x: 0, y: 3)

        // MARK: Neck
        case .bowTie:
            BowTieShape()
                .fill(Color.sky)
                .overlay(
                    ZStack {
                        ForEach(0..<6, id: \.self) { i in
                            Circle().fill(Color.paper).frame(width: 9)
                                .position(x: [18, 34, 22, 112, 96, 108][i], y: [20, 40, 52, 20, 40, 52][i])
                        }
                    }
                    .clipShape(BowTieShape())
                )
                .frame(width: 130, height: 66)
                .position(x: 300, y: 402)
                .shadow(color: Self.pop, radius: 0, x: 0, y: 3)
            RoundedRectangle(cornerRadius: 8).fill(Color.sky.shade(-0.2)).frame(width: 24, height: 34)
                .position(x: 300, y: 402)

        case .cozyScarf:
            // Hanging end first, so the wrap sits over it
            ZStack {
                Rectangle().fill(Color.coral)
                VStack(spacing: 14) {
                    ForEach(0..<4, id: \.self) { _ in Rectangle().fill(Color.paper).frame(height: 8) }
                }
            }
            .frame(width: 44, height: 112)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .rotationEffect(.degrees(6))
            .position(x: 344, y: 470)
            .shadow(color: Self.pop, radius: 0, x: 0, y: 3)
            ScarfWrap()
                .stroke(Color.coral, style: StrokeStyle(lineWidth: 36, lineCap: .round))
            ScarfWrap()
                .stroke(Color.paper, style: StrokeStyle(lineWidth: 36, lineCap: .butt, dash: [8, 22]))

        case .goldMedal:
            MedalRibbon()
                .stroke(Color.sky, style: StrokeStyle(lineWidth: 18, lineCap: .round, lineJoin: .round))
            ZStack {
                Circle()
                    .fill(RadialGradient(colors: [Color(hex: 0xFFE7A6), Color.sunny.shade(-0.15)],
                                         center: UnitPoint(x: 0.35, y: 0.3), startRadius: 2, endRadius: 40))
                    .overlay(Circle().strokeBorder(Color.sunny.shade(-0.35), lineWidth: 4))
                StarShape().fill(Color.sunny.shade(-0.3)).frame(width: 30, height: 30)
            }
            .frame(width: 64, height: 64)
            .position(x: 300, y: 510)
            .shadow(color: Self.pop, radius: 0, x: 0, y: 3)

        // MARK: Back (drawn behind the body)
        case .heroCape:
            CapeShape()
                .fill(LinearGradient(colors: [Color.coral.shade(0.1), Color.coral.shade(-0.22)],
                                     startPoint: .top, endPoint: .bottom))

        case .butterflyWings:
            ForEach([-1.0, 1.0], id: \.self) { side in
                ZStack {
                    Ellipse()
                        .fill(Color.lavender.shade(-0.12))
                        .overlay(Ellipse().strokeBorder(Self.lavenderDeep, lineWidth: 5))
                        .overlay(Circle().fill(Color.paper.opacity(0.8)).frame(width: 34).offset(x: side * -24, y: -10))
                        .frame(width: 180, height: 128)
                        .rotationEffect(.degrees(side * 32))
                        .position(x: 300 + side * 120, y: 438)
                    Ellipse()
                        .fill(Color(hex: 0xF4C6D6))
                        .overlay(Ellipse().strokeBorder(Self.lavenderDeep, lineWidth: 5))
                        .frame(width: 118, height: 92)
                        .rotationEffect(.degrees(side * -22))
                        .position(x: 300 + side * 96, y: 552)
                }
            }

        case .jetpack:
            RoundedRectangle(cornerRadius: 20).fill(Color.deepTeal.shade(0.35))
                .frame(width: 290, height: 110).position(x: 300, y: 468)
            ForEach([168.0, 432.0], id: \.self) { x in
                Flame().fill(Color.sunny).frame(width: 34, height: 56).position(x: x, y: 590)
                Flame().fill(Color.coral).frame(width: 20, height: 34).position(x: x, y: 584)
                RoundedRectangle(cornerRadius: 6).fill(Color.deepTeal.shade(0.2))
                    .frame(width: 36, height: 18).position(x: x, y: 556)
                Capsule()
                    .fill(LinearGradient(colors: [Color.sky.shade(0.2), Color.sky.shade(-0.2)],
                                         startPoint: .leading, endPoint: .trailing))
                    .overlay(Capsule().fill(Color.paper.opacity(0.5)).frame(width: 8).padding(.vertical, 18).offset(x: -10))
                    .frame(width: 56, height: 150)
                    .position(x: x, y: 474)
            }

        // MARK: Shoes (on both paws)
        case .sneakers:
            ForEach([258.0, 342.0], id: \.self) { x in
                Shoe(upper: .coral, sole: .paper, x: x)
                ForEach(0..<3, id: \.self) { i in
                    Capsule().fill(Color.paper).frame(width: 26, height: 5)
                        .position(x: x, y: 700 + CGFloat(i) * 9)
                }
            }

        case .highTops:
            ForEach([264.0, 336.0], id: \.self) { x in
                RoundedRectangle(cornerRadius: 14).fill(Color.sky.shade(-0.05))
                    .frame(width: 62, height: 56).position(x: x, y: 692)
                Circle().fill(Color.paper).overlay(StarShape().fill(Color.sky).padding(4))
                    .frame(width: 24).position(x: x, y: 688)
            }
            ForEach([258.0, 342.0], id: \.self) { x in
                Shoe(upper: .sky, sole: .paper, x: x)
            }

        case .rainBoots:
            ForEach([264.0, 336.0], id: \.self) { x in
                RoundedRectangle(cornerRadius: 16)
                    .fill(LinearGradient(colors: [Color.sunny.shade(0.12), Color.sunny.shade(-0.08)],
                                         startPoint: .leading, endPoint: .trailing))
                    .overlay(Capsule().fill(Color.paper.opacity(0.45)).frame(width: 8).padding(.vertical, 12).offset(x: -16))
                    .frame(width: 68, height: 90)
                    .position(x: x, y: 684)
                Capsule().fill(Color.sunny.shade(-0.25)).frame(width: 72, height: 12).position(x: x, y: 642)
            }
            ForEach([258.0, 342.0], id: \.self) { x in
                Shoe(upper: Color.sunny.shade(-0.02), sole: Color.sunny.shade(-0.35), x: x)
            }

        default:
            EmptyView()
        }
    }
}

// MARK: Pieces

/// One shoe over a paw (paw art: ellipse rx 54, ry 28 centered at x, 724).
private struct Shoe: View {
    let upper: Color
    let sole: Color
    let x: CGFloat

    var body: some View {
        ZStack {
            Capsule().fill(sole).frame(width: 128, height: 22).position(x: x, y: 746)
            Ellipse()
                .fill(LinearGradient(colors: [upper.shade(0.12), upper.shade(-0.1)], startPoint: .top, endPoint: .bottom))
                .frame(width: 122, height: 62)
                .position(x: x, y: 722)
            Ellipse().fill(Color.white.opacity(0.35)).frame(width: 40, height: 12).position(x: x - 22, y: 708)
        }
        .frame(width: 600, height: 800)
        .shadow(color: .black.opacity(0.1), radius: 0, x: 0, y: 2)
    }
}

/// Five round petals around a sunny middle.
private struct Flower: View {
    let petal: Color

    var body: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                let a = Double(i) * 2 * .pi / 5 - .pi / 2
                Circle().fill(petal)
                    .overlay(Circle().strokeBorder(petal.shade(-0.18), lineWidth: 2))
                    .frame(width: 22)
                    .offset(x: CGFloat(cos(a)) * 11, y: CGFloat(sin(a)) * 11)
            }
            Circle().fill(Color.sunny).frame(width: 16)
        }
    }
}

private struct Headband: Shape {
    nonisolated func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: 150, y: 200))
        p.addQuadCurve(to: CGPoint(x: 450, y: 200), control: CGPoint(x: 300, y: -52))
        return p
    }
}

private struct BowTieShape: Shape {
    nonisolated func path(in r: CGRect) -> Path {
        var p = Path()
        let c = CGPoint(x: r.midX, y: r.midY)
        for side in [-1.0, 1.0] {
            let edge = side < 0 ? r.minX : r.maxX
            p.move(to: c)
            p.addLine(to: CGPoint(x: edge, y: r.minY + 4))
            p.addQuadCurve(to: CGPoint(x: edge, y: r.maxY - 4), control: CGPoint(x: edge + side * 8, y: r.midY))
            p.closeSubpath()
        }
        return p
    }
}

private struct ScarfWrap: Shape {
    nonisolated func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: 236, y: 390))
        p.addQuadCurve(to: CGPoint(x: 364, y: 390), control: CGPoint(x: 300, y: 426))
        return p
    }
}

private struct MedalRibbon: Shape {
    nonisolated func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: 262, y: 392))
        p.addLine(to: CGPoint(x: 300, y: 486))
        p.addLine(to: CGPoint(x: 338, y: 392))
        return p
    }
}

/// From the shoulders, flaring out to a wavy hem behind the legs.
private struct CapeShape: Shape {
    nonisolated func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: 236, y: 398))
        p.addLine(to: CGPoint(x: 364, y: 398))
        p.addCurve(to: CGPoint(x: 452, y: 698), control1: CGPoint(x: 420, y: 480), control2: CGPoint(x: 446, y: 600))
        p.addQuadCurve(to: CGPoint(x: 376, y: 692), control: CGPoint(x: 414, y: 716))
        p.addQuadCurve(to: CGPoint(x: 300, y: 698), control: CGPoint(x: 338, y: 716))
        p.addQuadCurve(to: CGPoint(x: 224, y: 692), control: CGPoint(x: 262, y: 716))
        p.addQuadCurve(to: CGPoint(x: 148, y: 698), control: CGPoint(x: 186, y: 716))
        p.addCurve(to: CGPoint(x: 236, y: 398), control1: CGPoint(x: 154, y: 600), control2: CGPoint(x: 180, y: 480))
        p.closeSubpath()
        return p
    }
}

/// A flame pointing down.
private struct Flame: Shape {
    nonisolated func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: r.minX, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX, y: r.minY))
        p.addQuadCurve(to: CGPoint(x: r.midX, y: r.maxY), control: CGPoint(x: r.maxX, y: r.midY + r.height * 0.2))
        p.addQuadCurve(to: CGPoint(x: r.minX, y: r.minY), control: CGPoint(x: r.minX, y: r.midY + r.height * 0.2))
        p.closeSubpath()
        return p
    }
}
