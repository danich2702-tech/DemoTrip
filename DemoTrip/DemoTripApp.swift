import SwiftUI

enum DemoScreen {
    case payment
    case success
    case receipt
}

@main
struct DemoTripApp: App {
    @State private var screen: DemoScreen = .payment

    var body: some Scene {
        WindowGroup {
            ZStack {
                AppColors.bgDark.ignoresSafeArea()

                switch screen {
                case .payment:
                    PaymentView(
                        onPay: {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                screen = .success
                            }
                        }
                    )
                    .transition(.opacity)

                case .success:
                    SuccessView(
                        onClose: {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                screen = .payment
                            }
                        },
                        onReceipt: {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                screen = .receipt
                            }
                        },
                        onGoToPurchases: {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                screen = .payment
                            }
                        }
                    )
                    .transition(.opacity)

                case .receipt:
                    ReceiptView(
                        onBack: {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                screen = .success
                            }
                        }
                    )
                    .transition(.move(edge: .trailing))
                }
            }
            .preferredColorScheme(.dark)
        }
    }
}
