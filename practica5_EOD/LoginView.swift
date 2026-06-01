import SwiftUI
import FirebaseAuth

struct LoginView: View {
    
    @State private var email = ""
    @State private var password = ""
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false
    @State private var showHome = false
    @State private var showRegister = false
    @State private var showRecover = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.background.ignoresSafeArea()
                
                VStack(spacing: 22) {
                    
                    Spacer()
                    
                    Image(systemName: "qrcode.viewfinder")
                        .font(.system(size: 80))
                        .foregroundColor(AppTheme.primary)
                    
                    Text("Genera QR")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(AppTheme.primary)
                    
                    VStack(spacing: 14) {
                        TextField("Email", text: $email)
                            .textFieldStyle(.roundedBorder)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.emailAddress)
                        
                        SecureField("Password", text: $password)
                            .textFieldStyle(.roundedBorder)
                        
                        Button("Login") {
                            login()
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        
                        Button("Recuperar password") {
                            showRecover = true
                        }
                        .foregroundColor(AppTheme.secondary)
                        
                        Button("Crear cuenta") {
                            showRegister = true
                        }
                        .foregroundColor(AppTheme.primary)
                    }
                    .padding()
                    .background(AppTheme.card)
                    .cornerRadius(18)
                    .shadow(radius: 6)
                    
                    Spacer()
                    
                    NavigationLink("", destination: HomeView(), isActive: $showHome)
                }
                .padding()
            }
            .navigationDestination(isPresented: $showRegister) {
                RegisterView()
            }
            .navigationDestination(isPresented: $showRecover) {
                RecoverPasswordView()
            }
            .alert(alertTitle, isPresented: $showAlert) {
                Button("Aceptar", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    func login() {
        if email.isEmpty || password.isEmpty {
            alertTitle = "Datos incompletos"
            alertMessage = "Escribe tu correo y contraseña."
            showAlert = true
            return
        }
        
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                alertTitle = "Error en login"
                alertMessage = firebaseErrorMessage(error)
                showAlert = true
            } else {
                showHome = true
            }
        }
    }
}

#Preview {
    LoginView()
}
