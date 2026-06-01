import SwiftUI

struct AppTheme {
    static let primary = Color(red: 43/255, green: 58/255, blue: 74/255)
    static let secondary = Color(red: 93/255, green: 109/255, blue: 126/255)
    static let background = Color(red: 245/255, green: 247/255, blue: 250/255)
    static let card = Color.white
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(AppTheme.primary)
            .cornerRadius(12)
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}
