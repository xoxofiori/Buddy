import SwiftUI

/// Boy or girl look for the pup shown in this part of the screen.
extension EnvironmentValues {
    @Entry var buddyLook: PetLook = .boy
}

/// The girl pup's eyelashes: three little lashes at the outer corner of each eye,
/// following whichever eye art is showing (open, happy arc or closed arc).
/// Drawn on the 600 × 800 art canvas; the eye positions come from the eye SVGs.
struct EyelashArt: View {
    let eyes: BuddyEyes

    var body: some View {
        Self.lashes(for: eyes)
            .stroke(Color(hex: 0x3B2620), style: StrokeStyle(lineWidth: 6, lineCap: .round))
            .frame(width: 600, height: 800)
    }

    /// One lash: from `base` outward along `normal` for `length`, with a slight outward flick.
    private static func lash(_ p: inout Path, base: CGPoint, normal: CGPoint, length: CGFloat, flick: CGFloat) {
        let tip = CGPoint(x: base.x + normal.x * length, y: base.y + normal.y * length)
        let side = CGPoint(x: -normal.y * flick, y: normal.x * flick)
        let control = CGPoint(x: (base.x + tip.x) / 2 + side.x, y: (base.y + tip.y) / 2 + side.y)
        p.move(to: base)
        p.addQuadCurve(to: tip, control: control)
    }

    private static func normalized(_ v: CGPoint) -> CGPoint {
        let l = max(0.0001, hypot(v.x, v.y))
        return CGPoint(x: v.x / l, y: v.y / l)
    }

    /// Lashes for the left eye (viewer's left), mirrored for the right eye.
    static func lashes(for eyes: BuddyEyes) -> Path {
        var left = Path()
        switch eyes {
        case .open:
            // Eye white: ellipse centered (246, 198), rx 42, ry 48. Lashes on the upper-outer edge.
            for (angle, length) in [(140.0, 18.0), (158.0, 17.0), (176.0, 14.0)] {
                let r = angle * .pi / 180
                let base = CGPoint(x: 246 + 42 * cos(r), y: 198 - 48 * sin(r))
                let normal = normalized(CGPoint(x: cos(r) / 42, y: -sin(r) / 48))
                lash(&left, base: base, normal: normal, length: length, flick: -3)
            }
        case .happy, .closed:
            // Happy: arc M212 216 Q246 176 280 216 (lashes point up and out).
            // Closed: arc M212 206 Q246 230 280 206 (lashes point down and out).
            let happy = eyes == .happy
            let p0 = CGPoint(x: 212, y: happy ? 216 : 206)
            let p1 = CGPoint(x: 246, y: happy ? 176 : 230)
            let p2 = CGPoint(x: 280, y: happy ? 216 : 206)
            for (t, length) in [(0.04, 16.0), (0.16, 15.0), (0.28, 12.0)] {
                let u = 1 - t
                let base = CGPoint(x: u * u * p0.x + 2 * u * t * p1.x + t * t * p2.x,
                                   y: u * u * p0.y + 2 * u * t * p1.y + t * t * p2.y)
                let d = CGPoint(x: 2 * u * (p1.x - p0.x) + 2 * t * (p2.x - p1.x),
                                y: 2 * u * (p1.y - p0.y) + 2 * t * (p2.y - p1.y))
                // Turn the arc's direction a quarter turn, away from the eye.
                let normal = normalized(happy ? CGPoint(x: d.y, y: -d.x) : CGPoint(x: -d.y, y: d.x))
                let tilted = normalized(CGPoint(x: normal.x - 0.35, y: normal.y))   // lean outward
                lash(&left, base: base, normal: tilted, length: length, flick: happy ? -2 : 2)
            }
        }
        var both = left
        both.addPath(left.applying(CGAffineTransform(a: -1, b: 0, c: 0, d: 1, tx: 600, ty: 0)))
        return both
    }
}

/// The girl pup's pink bow, sitting at the top of her right ear (viewer's right).
/// Drawn on the 600 × 800 canvas and turned with the ear, so it flops along with it.
struct BowArt: View {
    static let pink = Color(hex: 0xF4A3BE)
    static let shade = Color(hex: 0xE27B9C)

    var body: some View {
        Canvas { ctx, _ in
            ctx.translateBy(x: 432, y: 128)
            ctx.rotate(by: .degrees(14))
            ctx.scaleBy(x: 1.3, y: 1.3)

            // Ribbon tails hanging down
            var tails = Path()
            tails.move(to: CGPoint(x: -5, y: 4))
            tails.addLine(to: CGPoint(x: -22, y: 36))
            tails.addLine(to: CGPoint(x: -12, y: 33))
            tails.addLine(to: CGPoint(x: -6, y: 42))
            tails.addLine(to: CGPoint(x: 2, y: 6))
            tails.closeSubpath()
            tails.move(to: CGPoint(x: 5, y: 4))
            tails.addLine(to: CGPoint(x: 20, y: 38))
            tails.addLine(to: CGPoint(x: 10, y: 34))
            tails.addLine(to: CGPoint(x: 4, y: 43))
            tails.addLine(to: CGPoint(x: -2, y: 6))
            tails.closeSubpath()
            ctx.fill(tails, with: .color(Self.shade))

            // Two loops
            for side in [-1.0, 1.0] {
                var loop = Path()
                loop.move(to: .zero)
                loop.addCurve(to: CGPoint(x: 46 * side, y: -4),
                              control1: CGPoint(x: 12 * side, y: -32), control2: CGPoint(x: 48 * side, y: -32))
                loop.addCurve(to: .zero,
                              control1: CGPoint(x: 45 * side, y: 20), control2: CGPoint(x: 14 * side, y: 16))
                ctx.fill(loop, with: .color(Self.pink))

                var fold = Path()
                fold.move(to: CGPoint(x: 4 * side, y: 2))
                fold.addCurve(to: CGPoint(x: 30 * side, y: 2),
                              control1: CGPoint(x: 12 * side, y: -12), control2: CGPoint(x: 28 * side, y: -12))
                fold.addCurve(to: CGPoint(x: 4 * side, y: 2),
                              control1: CGPoint(x: 26 * side, y: 10), control2: CGPoint(x: 12 * side, y: 9))
                ctx.fill(fold, with: .color(Self.shade.opacity(0.55)))
            }

            // Knot
            let knot = Path(roundedRect: CGRect(x: -9, y: -10, width: 18, height: 20), cornerRadius: 7)
            ctx.fill(knot, with: .color(Self.shade))
            let shine = Path(ellipseIn: CGRect(x: -26, y: -18, width: 12, height: 6))
            ctx.fill(shine, with: .color(.white.opacity(0.45)))
        }
        .frame(width: 600, height: 800)
    }
}
