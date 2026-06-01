import SwiftUI

struct SplashScreenView: View {
    
    @State private var showLogin = false
    @State private var scale = 0.8
    @State private var opacity = 0.0
    
    var body: some View {
        if showLogin {
            LoginView()
        } else {
            ZStack {
                AppTheme.primary.ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Image(systemName: "qrcode.viewfinder")
                        .font(.system(size: 90))
                        .foregroundColor(.white)
                        .scaleEffect(scale)
                        .opacity(opacity)
                    
                    Text("Genera QR")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.white)
                        .opacity(opacity)
                    
                    Text("Boletos electrónicos")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.85))
                        .opacity(opacity)
                }
            }
            .onAppear {
                withAnimation(.easeOut(duration: 0.8)) {
                    scale = 1.0
                    opacity = 1.0
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    showLogin = true
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
