import SwiftUI

struct ContentView: View {
    @State private var activationCode = ""
    @State private var statusMessage = "Enter your activation code"

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 22) {
                Text("ONE4K")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.white)

                Text("Enter Activation Code")
                    .foregroundColor(.white.opacity(0.75))

                TextField("Numeric code", text: $activationCode)
                    .keyboardType(.numberPad)
                    .textContentType(.oneTimeCode)
                    .padding()
                    .background(Color.white)
                    .foregroundColor(.black)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .padding(.horizontal, 28)
                    .onChange(of: activationCode) { newValue in
                        activationCode = String(newValue.filter(\.isNumber).prefix(32))
                    }

                Button {
                    statusMessage = "Activation is not connected yet. API analysis is still required."
                } label: {
                    Text("LOGIN")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .padding(.horizontal, 28)

                Text(statusMessage)
                    .font(.footnote)
                    .foregroundColor(.white.opacity(0.65))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 28)
            }
        }
    }
}
