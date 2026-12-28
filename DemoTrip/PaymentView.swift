import SwiftUI

struct PaymentView: View {
    let onPay: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            // Верхняя навигация
            HStack {
                Button(action: {}) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 22, weight: .regular))
                        .foregroundColor(.white)
                        .frame(width: 36, height: 36, alignment: .leading)
                }
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.top, 4)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Иконка автобуса
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .fill(AppColors.buttonLight)
                        .frame(width: 72, height: 72)
                        .overlay(
                            Image(systemName: "bus.fill")
                                .font(.system(size: 34))
                                .foregroundColor(Color(white: 0.15))
                        )
                        .padding(.top, 14)

                    Text("Оплата проезда на bilet.nspk.ru")
                        .font(.system(size: 21, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)

                    Text("Оплата через СБП")
                        .font(.system(size: 15))
                        .foregroundColor(AppColors.textSecondary)
                        .padding(.top, 6)

                    // Блок счёта и параметров
                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Номер счёта")
                                .font(.system(size: 14))
                                .foregroundColor(AppColors.textSecondary)

                            HStack(spacing: 14) {
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(Color(white: 0.14))
                                    .frame(width: 44, height: 44)
                                    .overlay(
                                        Text("₽")
                                            .font(.system(size: 22, weight: .semibold))
                                            .foregroundColor(AppColors.textSecondary)
                                    )

                                VStack(alignment: .leading, spacing: 3) {
                                    Text("4 016,19 ₽")
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundColor(.white)
                                    HStack(spacing: 8) {
                                        Text("Текущий счёт")
                                            .foregroundColor(.white.opacity(0.85))
                                        Text("··2576")
                                            .foregroundColor(AppColors.textSecondary)
                                    }
                                    .font(.system(size: 14))
                                }

                                Spacer()

                                Image(systemName: "chevron.down")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(AppColors.textSecondary)
                            }
                            .padding(14)
                            .background(AppColors.cardDarkElevated)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }

                        infoRow(label: "Сумма", value: "42 ₽")
                        infoRow(label: "Комиссия", value: "0 ₽")
                        infoRow(
    label: "Назначение платежа",
    value: "Оплата поездки от \(currentPaymentDate), Автобус 65"
)


                        // Предупреждение о кэшбэке
                        HStack(alignment: .top, spacing: 14) {
                            Circle()
                                .fill(AppColors.warningOrange)
                                .frame(width: 20, height: 20)
                                .overlay(
                                    Text("!")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundColor(.black)
                                )
                                .padding(.top, 2)

                            Text("При оплате через СБП кэшбэк\nот банка не начисляется")
                                .font(.system(size: 15))
                                .foregroundColor(AppColors.textSecondary)
                                .lineSpacing(3)

                            Spacer()
                        }
                        .padding(16)
                        .background(AppColors.cardDark)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                    .padding(.top, 30)
                    .padding(.bottom, 20)
                }
                .padding(.horizontal, 16)
            }

            // Широкая кнопка оплаты
            Button(action: onPay) {
                Text("Оплатить")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(AppColors.buttonLight)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 12)

            BottomTabBarView(activeIndex: 3)
        }
        .background(AppColors.bgDark)
    }

    private func infoRow(label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.system(size: 14))
                .foregroundColor(AppColors.textSecondary)
            Text(value)
                .font(.system(size: 17))
                .foregroundColor(.white)
        }
    }
    private var currentPaymentDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm"
        return formatter.string(from: Date())
    }
}
