import SwiftUI
import FirebaseAuth

struct HomeView: View {
    
    @State private var regresarLogin = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.background.ignoresSafeArea()
                
                VStack(spacing: 24) {
                    
                    Spacer()
                    
                    Image(systemName: "ticket.fill")
                        .font(.system(size: 80))
                        .foregroundColor(AppTheme.primary)
                    
                    Text("Boletos QR")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(AppTheme.primary)
                    
                    VStack(spacing: 16) {
                        
                        NavigationLink {
                            ContentView()
                        } label: {
                            Label("Crear boleto QR", systemImage: "qrcode")
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        
                        NavigationLink {
                            EditProfileView()
                        } label: {
                            Label("Editar cuenta", systemImage: "person.crop.circle")
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        
                        Button {
                            cerrarSesion()
                        } label: {
                            Label("Cerrar sesión", systemImage: "rectangle.portrait.and.arrow.right")
                        }
                        .buttonStyle(PrimaryButtonStyle())
                    }
                    .padding()
                    .background(AppTheme.card)
                    .cornerRadius(18)
                    .shadow(radius: 6)
                    
                    Spacer()
                }
                .padding()
            }
            .navigationBarBackButtonHidden(true)
            .alert(alertTitle, isPresented: $showAlert) {
                Button("Aceptar", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
            .fullScreenCover(isPresented: $regresarLogin) {
                LoginView()
            }
        }
    }
    
    func cerrarSesion() {
        do {
            try Auth.auth().signOut()
            regresarLogin = true
        } catch {
            alertTitle = "Error"
            alertMessage = "No se pudo cerrar sesión."
            showAlert = true
        }
    }
}

#Preview {
    HomeView()
}
