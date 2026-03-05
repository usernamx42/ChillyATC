//
//  Theme.swift
//  chillyATC
//
//  Gradient theme system — Sunrise (light) & Sunset (dark)
//

import SwiftUI

// MARK: - App Theme

struct AppTheme {

    // MARK: - Sunrise Palette (Light Mode)

    static let sunriseTop = Color(red: 0.98, green: 0.85, blue: 0.70)       // Warm peach
    static let sunriseMid = Color(red: 1.0,  green: 0.92, blue: 0.75)       // Golden glow
    static let sunriseBottom = Color(red: 0.88, green: 0.94, blue: 1.0)     // Soft sky blue

    static let sunriseAccentATC = Color(red: 0.20, green: 0.72, blue: 0.55) // Teal-green
    static let sunriseAccentMusic = Color(red: 0.30, green: 0.55, blue: 0.85) // Sky blue
    static let sunriseAccentLive = Color(red: 0.90, green: 0.45, blue: 0.25)  // Warm coral

    static let sunriseCard = Color(red: 1.0, green: 0.97, blue: 0.93).opacity(0.85) // Frosted warm
    static let sunriseText = Color(red: 0.25, green: 0.20, blue: 0.18)      // Dark warm brown
    static let sunriseSecondary = Color(red: 0.55, green: 0.48, blue: 0.42) // Muted brown

    // MARK: - Sunset Palette (Dark Mode)

    static let sunsetTop = Color(red: 0.08, green: 0.06, blue: 0.18)        // Deep night
    static let sunsetMid = Color(red: 0.22, green: 0.08, blue: 0.25)        // Dark purple
    static let sunsetBottom = Color(red: 0.12, green: 0.05, blue: 0.10)     // Deep plum

    static let sunsetAccentATC = Color(red: 0.30, green: 0.85, blue: 0.65)  // Neon mint
    static let sunsetAccentMusic = Color(red: 0.55, green: 0.50, blue: 0.95) // Soft violet
    static let sunsetAccentLive = Color(red: 1.0,  green: 0.55, blue: 0.30)  // Sunset orange

    static let sunsetCard = Color(red: 0.14, green: 0.10, blue: 0.22).opacity(0.85) // Frosted dark
    static let sunsetText = Color(red: 0.95, green: 0.92, blue: 0.90)       // Warm white
    static let sunsetSecondary = Color(red: 0.60, green: 0.55, blue: 0.65)  // Muted lavender

    // MARK: - Adaptive Gradients

    static func backgroundGradient(for scheme: ColorScheme) -> LinearGradient {
        switch scheme {
        case .light:
            return LinearGradient(
                colors: [sunriseTop, sunriseMid, sunriseBottom],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .dark:
            return LinearGradient(
                colors: [sunsetTop, sunsetMid, sunsetBottom],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        @unknown default:
            return LinearGradient(
                colors: [sunsetTop, sunsetMid, sunsetBottom],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }

    static func cardBackground(for scheme: ColorScheme) -> Color {
        scheme == .dark ? sunsetCard : sunriseCard
    }

    static func primaryText(for scheme: ColorScheme) -> Color {
        scheme == .dark ? sunsetText : sunriseText
    }

    static func secondaryText(for scheme: ColorScheme) -> Color {
        scheme == .dark ? sunsetSecondary : sunriseSecondary
    }

    static func atcAccent(for scheme: ColorScheme) -> Color {
        scheme == .dark ? sunsetAccentATC : sunriseAccentATC
    }

    static func musicAccent(for scheme: ColorScheme) -> Color {
        scheme == .dark ? sunsetAccentMusic : sunriseAccentMusic
    }

    static func liveAccent(for scheme: ColorScheme) -> Color {
        scheme == .dark ? sunsetAccentLive : sunriseAccentLive
    }

    // MARK: - Card Gradient (subtle shimmer on cards)

    static func cardGradient(for scheme: ColorScheme) -> LinearGradient {
        switch scheme {
        case .light:
            return LinearGradient(
                colors: [
                    Color(red: 1.0, green: 0.97, blue: 0.93).opacity(0.9),
                    Color(red: 0.96, green: 0.94, blue: 0.98).opacity(0.8)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .dark:
            return LinearGradient(
                colors: [
                    Color(red: 0.16, green: 0.12, blue: 0.24).opacity(0.9),
                    Color(red: 0.12, green: 0.08, blue: 0.18).opacity(0.8)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        @unknown default:
            return LinearGradient(
                colors: [
                    Color(red: 0.16, green: 0.12, blue: 0.24).opacity(0.9),
                    Color(red: 0.12, green: 0.08, blue: 0.18).opacity(0.8)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }

    // MARK: - Accent Gradients (for buttons/toggles)

    static func atcGradient(for scheme: ColorScheme) -> LinearGradient {
        let accent = atcAccent(for: scheme)
        return LinearGradient(
            colors: [accent, accent.opacity(0.7)],
            startPoint: .leading,
            endPoint: .trailing
        )
    }

    static func musicGradient(for scheme: ColorScheme) -> LinearGradient {
        let accent = musicAccent(for: scheme)
        return LinearGradient(
            colors: [accent, accent.opacity(0.7)],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}
