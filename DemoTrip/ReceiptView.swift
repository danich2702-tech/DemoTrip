import SwiftUI
import UIKit

struct ReceiptView: View {
    let onBack: () -> Void
    @State private var showShareSheet = false
    @State private var renderedImage: UIImage?

    var body: some View {
        VStack(spacing: 0) {
            // Верхняя панель
            ZStack {
                Text("Квитанция")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.white)

                HStack {
                    Button(action: onBack) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundColor(.white)
                            .frame(width: 36, height: 36, alignment: .leading)
                    }
                    Spacer()
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)

            Spacer(minLength: 10)

            // Светлая карточка квитанции
            ReceiptCardContent()
                .padding(.horizontal, 4)

            Spacer(minLength: 12)

            // Кнопка отправки/сохранения
            Button(action: shareReceipt) {
                Text("Отправить или сохранить")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(AppColors.buttonLight)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 12)

            BottomTabBarView(activeIndex: 3)
        }
        .background(AppColors.bgDark)
        .sheet(isPresented: $showShareSheet) {
            if let img = renderedImage {
                ActivityShareSheet(items: [img])
            }
        }
    }

    @MainActor
    private func shareReceipt() {
        let renderer = ImageRenderer(content: ReceiptCardContent().frame(width: 380))
        renderer.scale = 3.0
        if let uiImage = renderer.uiImage {
            renderedImage = uiImage
            showShareSheet = true
        }
    }
}

struct ReceiptCardContent: View {
    let date: Date = Date()

    private var formedMskString: String {
        let f = DateFormatter()
        f.timeZone = TimeZone(identifier: "Europe/Moscow")
        f.dateFormat = "dd.MM.yyyy HH:mm"
        return "\(f.string(from: date)) мск"
    }

    private var dateTimeString: String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return f.string(from: date)
    }

    private var shortDateString: String {
        let f = DateFormatter()
        f.dateFormat = "dd.MM.yy"
        return f.string(from: date)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Шапка: логотип А и дата формирования
            HStack(alignment: .top) {
                VStack(spacing: 2) {
                    Text("A")
                        .font(.system(size: 34, weight: .heavy))
                        .foregroundColor(AppColors.accentRed)
                        .frame(height: 30)
                    Rectangle()
                        .fill(AppColors.accentRed)
                        .frame(width: 24, height: 4)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 2) {
                    Text("Сформирована")
                    Text(formedMskString)
                }
                .font(.system(size: 10))
                .foregroundColor(Color(white: 0.55))
            }

            Text("Квитанция об оплате")
                .font(.system(size: 19, weight: .bold))
                .foregroundColor(.black)
                .padding(.top, 26)

            // Две колонки реквизитов
            HStack(alignment: .top, spacing: 14) {
                VStack(alignment: .leading, spacing: 11) {
                    receiptField("Сумма перевода", "42.00 RUR")
                    receiptField("Дата и время", dateTimeString)
                    receiptField("Получатель", "Транспорт")
                    receiptField("Отправитель", "Щелкунов Данил Витальевич")
                    receiptField("Статус", "Выполнен")
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                VStack(alignment: .leading, spacing: 11) {
                    receiptField("Карта списания", "220015******1636")
                    receiptField("Счет списания", "40817810405900242576")
                    receiptField(
                        "Наименование операции",
                        "220015++++++1636\n40724778\\RU\\Ekaterinburg\\TRANSPORT TPP\n\(shortDateString) \(shortDateString)    42.00 RUR MCC4131"
                    )
                    receiptField("Код торговой точки", "MCC 4131")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.top, 18)

            // Синий штамп банка
            VStack(spacing: 4) {
                Text("АО «АЛЬФА-БАНК»\nБИК 044525593 ИНН 7728168971\nк/сч 30101810200000000593")
                    .font(.system(size: 8.5, weight: .medium))
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
                Text("ИСПОЛНЕНО")
                    .font(.system(size: 10, weight: .bold))
                    .padding(.top, 2)
            }
            .foregroundColor(AppColors.stampBlue)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .overlay(
                Rectangle().stroke(AppColors.stampBlue, lineWidth: 1)
            )
            .padding(.top, 20)

            Spacer(minLength: 48)

            // Подвал с контактами
            HStack(alignment: .bottom) {
                Spacer()
                Text("alfabank.ru")
                    .font(.system(size: 10, weight: .bold))
                    .padding(.trailing, 18)
                Text("АО «АЛЬФА-БАНК»\nул. Каланчёвская, 27\nМосква, 107078")
                    .font(.system(size: 7.5))
                    .lineSpacing(1.5)
                    .padding(.trailing, 18)
                Text("+7 495 620 91 91\n+7 495 974 25 15\nmail@alfabank.ru")
                    .font(.system(size: 7.5))
                    .lineSpacing(1.5)
            }
            .foregroundColor(AppColors.accentRed)
        }
        .padding(.horizontal, 22)
        .padding(.vertical, 24)
        .frame(maxWidth: .infinity)
        .background(Color.white)
    }

    private func receiptField(_ label: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2.5) {
            Text(label)
                .font(.system(size: 9.5))
                .foregroundColor(Color(white: 0.55))
            Text(value)
                .font(.system(size: 10.5))
                .foregroundColor(.black)
                .lineSpacing(1.5)
        }
    }
}

struct ActivityShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
