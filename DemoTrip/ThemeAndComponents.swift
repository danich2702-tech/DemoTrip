import SwiftUI

enum AppColors {
    static let bgDark = Color(red: 0.06, green: 0.06, blue: 0.06)
    static let tabBarDark = Color(red: 0.07, green: 0.07, blue: 0.07)
    static let cardDark = Color(red: 0.11, green: 0.11, blue: 0.12)
    static let cardDarkElevated = Color(red: 0.15, green: 0.15, blue: 0.16)
    static let successCardDark = Color(red: 0.15, green: 0.15, blue: 0.16)
    static let iconBgDark = Color(red: 0.20, green: 0.20, blue: 0.21)
    static let textPrimary = Color.white
    static let textSecondary = Color(red: 0.56, green: 0.56, blue: 0.58)
    static let accentRed = Color(red: 0.94, green: 0.19, blue: 0.14)
    static let accentGreen = Color(red: 0.08, green: 0.79, blue: 0.33)
    static let warningOrange = Color(red: 0.95, green: 0.36, blue: 0.15)
    static let stampBlue = Color(red: 0.20, green: 0.45, blue: 0.77)
    static let buttonLight = Color(red: 0.95, green: 0.95, blue: 0.96)
}

struct BottomTabBarView: View {
    var activeIndex: Int = 3

    var body: some View {
        HStack(spacing: 0) {
            tabItem(icon: "house.fill", title: "Главный", isActive: activeIndex == 0)
            tabItem(icon: "arrow.left.arrow.right.circle.fill", title: "Платежи", isActive: activeIndex == 1)
            tabItem(icon: "heart.fill", title: "Выгода", isActive: activeIndex == 2, badge: "40")
            tabItem(icon: "clock.fill", title: "История", isActive: activeIndex == 3)
            tabItem(icon: "ellipsis.message.fill", title: "Чаты", isActive: activeIndex == 4)
        }
        .padding(.top, 8)
        .padding(.bottom, 4)
        .background(AppColors.tabBarDark)
    }

    private func tabItem(icon: String, title: String, isActive: Bool, badge: String? = nil) -> some View {
        VStack(spacing: 4) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: icon)
                    .font(.system(size: 22))
                    .foregroundColor(isActive ? .white : AppColors.textSecondary)
                    .frame(width: 28, height: 24)

                if let badge = badge {
                    Text(badge)
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 1.5)
                        .background(AppColors.accentRed)
                        .clipShape(Capsule())
                        .offset(x: 12, y: -6)
                }
            }

            Text(title)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(isActive ? .white : AppColors.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}

/// Упрощённый векторный значок СБП для бейджа на экране успешной оплаты
struct SbpBadgeView: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.white)
                .frame(width: 28, height: 28)
                .shadow(color: .black.opacity(0.25), radius: 3, x: 0, y: 1)

            ZStack {
                Path { p in
                    p.move(to: CGPoint(x: 8, y: 4))
                    p.addLine(to: CGPoint(x: 14, y: 10))
                    p.addLine(to: CGPoint(x: 8, y: 10))
                    p.closeSubpath()
                }
                .fill(Color(red: 0.96, green: 0.72, blue: 0.0))

                Path { p in
                    p.move(to: CGPoint(x: 8, y: 4))
                    p.addLine(to: CGPoint(x: 4, y: 10))
                    p.addLine(to: CGPoint(x: 8, y: 10))
                    p.closeSubpath()
                }
                .fill(Color(red: 0.36, green: 0.25, blue: 0.65))

                Path { p in
                    p.move(to: CGPoint(x: 14, y: 10))
                    p.addLine(to: CGPoint(x: 8, y: 16))
                    p.addLine(to: CGPoint(x: 8, y: 10))
                    p.closeSubpath()
                }
                .fill(Color(red: 0.90, green: 0.22, blue: 0.21))

                Path { p in
                    p.move(to: CGPoint(x: 4, y: 10))
                    p.addLine(to: CGPoint(x: 8, y: 16))
                    p.addLine(to: CGPoint(x: 8, y: 10))
                    p.closeSubpath()
                }
                .fill(Color(red: 0.13, green: 0.65, blue: 0.35))
            }
            .frame(width: 18, height: 20)
        }
    }
}
