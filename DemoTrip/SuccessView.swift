import SwiftUI

struct SuccessView: View {
    let onClose: () -> Void
    let onReceipt: () -> Void
    let onGoToPurchases: () -> Void

    var body: some View {
        ZStack {
            // Тёмный фон с мягким свечением
            AppColors.bgDark.ignoresSafeArea()
            RadialGradient(
                colors: [Color.white.opacity(0.06), Color.clear],
                center: .top,
                startRadius: 20,
                endRadius: 260
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Шапка
                ZStack {
                    VStack(spacing: 3) {
                        Text("Оплата выполнена")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                        Text("Текущий счёт ··2576")
                            .font(.system(size: 13))
                            .foregroundColor(AppColors.textSecondary)
                    }

                    HStack {
                        Spacer()
                        Button(action: onClose) {
                            Circle()
                                .fill(Color(white: 0.55))
                                .frame(width: 28, height: 28)
                                .overlay(
                                    Image(systemName: "xmark")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(.black)
                                )
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)

                Spacer()

                // Центральная карточка с галочкой и суммой
                ZStack(alignment: .top) {
                    VStack(spacing: 0) {
                        Text("−42 ₽")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.top, 58)

                        Text("Оплата проезда на bilet.nspk.ru")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding(.top, 12)

                        Text("Оплата по QR через СБП")
                            .font(.system(size: 14))
                            .foregroundColor(AppColors.textSecondary)
                            .padding(.top, 6)

                        Button(action: onReceipt) {
                            VStack(spacing: 8) {
                                Circle()
                                    .fill(Color(white: 0.22))
                                    .frame(width: 52, height: 52)
                                    .overlay(
                                        Image(systemName: "doc.plaintext")
                                            .font(.system(size: 22))
                                            .foregroundColor(.white)
                                    )
                                Text("Квитанция")
                                    .font(.system(size: 13))
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.top, 26)
                        .padding(.bottom, 30)
                    }
                    .frame(maxWidth: .infinity)
                    .background(AppColors.successCardDark)
                    .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                    .padding(.top, 42)

                    // Зелёная иконка с бейджем СБП
                    ZStack(alignment: .bottomTrailing) {
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .fill(AppColors.accentGreen)
                            .frame(width: 82, height: 82)
                            .overlay(
                                Image(systemName: "checkmark")
                                    .font(.system(size: 38, weight: .bold))
                                    .foregroundColor(.white)
                            )

                        SbpBadgeView()
                            .offset(x: 6, y: 6)
                    }
                }
                .padding(.horizontal, 16)

                Spacer()

                // Широкая тёмная кнопка внизу
                Button(action: onGoToPurchases) {
                    Text("Перейти к покупкам")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(Color(white: 0.16))
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
        }
    }
}
