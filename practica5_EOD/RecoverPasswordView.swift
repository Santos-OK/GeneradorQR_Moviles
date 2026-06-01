import SwiftUI
import FirebaseAuth

struct RecoverPasswordView: View {
    
    @State private var email = ""
    
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false
    
    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()
            
            VStack(spacing: 22) {
                
                Spacer()
                
                Image(systemName: "lock.rotation")
                    .font(.system(size: 70))
                    .foregroundColor(AppTheme.primary)
                
                Text("Recuperar contraseña")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(AppTheme.primary)
                
                VStack(spacing: 14) {
                    
                    Text("Ingresa tu correo y te enviaremos un enlace para recuperar tu contraseña.")
                        .font(.subheadline)
                        .foregroundColor(AppTheme.secondary)
                        .multilineTextAlignment(.center)
                    
                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                    
                    Button("Recuperar contraseña") {
                        recuperarPassword()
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
        .alert(alertTitle, isPresented: $showAlert) {
            Button("Aceptar", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }
    
    func recuperarPassword() {
        if email.isEmpty {
            alertTitle = "Correo vacío"
            alertMessage = "Escribe tu correo electrónico."
            showAlert = true
            return
        }
        
        Auth.auth().sendPasswordReset(withEmail: email) { error in
            if let error = error {
                alertTitle = "Error"
                alertMessage = firebaseErrorMessage(error)
            } else {
                alertTitle = "Correo enviado"
                alertMessage = "Revisa tu correo para cambiar tu contraseña."
            }
            
            showAlert = true
        }
    }
}

#Preview {
    RecoverPasswordView()
}
