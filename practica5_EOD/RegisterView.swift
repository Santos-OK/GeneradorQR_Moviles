import SwiftUI
import FirebaseAuth
import FirebaseDatabase

struct RegisterView: View {
    
    @State private var email = ""
    @State private var password = ""
    @State private var nombre = ""
    @State private var apellido = ""
    @State private var carrera = ""
    @State private var semestre = ""
    
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false
    
    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    
                    Image(systemName: "person.crop.circle.badge.plus")
                        .font(.system(size: 70))
                        .foregroundColor(AppTheme.primary)
                        .padding(.top, 30)
                    
                    Text("Crear cuenta")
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
                        
                        TextField("Nombre", text: $nombre)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Apellido", text: $apellido)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Carrera", text: $carrera)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Semestre", text: $semestre)
                            .textFieldStyle(.roundedBorder)
                        
                        Button("Crear cuenta") {
                            crearCuenta()
                        }
                        .buttonStyle(PrimaryButtonStyle())
                    }
                    .padding()
                    .background(AppTheme.card)
                    .cornerRadius(18)
                    .shadow(radius: 6)
                }
                .padding()
            }
        }
        .alert(alertTitle, isPresented: $showAlert) {
            Button("Aceptar", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }
    
    func crearCuenta() {
        if email.isEmpty || password.isEmpty || nombre.isEmpty || apellido.isEmpty || carrera.isEmpty || semestre.isEmpty {
            alertTitle = "Datos incompletos"
            alertMessage = "Llena todos los campos para crear tu cuenta."
            showAlert = true
            return
        }
        
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            
            if let error = error {
                alertTitle = "Error al crear cuenta"
                alertMessage = firebaseErrorMessage(error)
                showAlert = true
                return
            }
            
            guard let uid = result?.user.uid else {
                alertTitle = "Error"
                alertMessage = "No se pudo obtener el usuario."
                showAlert = true
                return
            }
            
            let datosUsuario: [String: Any] = [
                "nombre": nombre,
                "apellido": apellido,
                "carrera": carrera,
                "semestre": semestre,
                "email": email
            ]
            
            Database.database().reference()
                .child("usuario")
                .child(uid)
                .setValue(datosUsuario) { error, _ in
                    
                    if let error = error {
                        alertTitle = "Error al guardar datos"
                        alertMessage = error.localizedDescription
                    } else {
                        alertTitle = "Cuenta creada"
                        alertMessage = "Tu cuenta se creó correctamente."
                    }
                    
                    showAlert = true
                }
        }
    }
}

#Preview {
    RegisterView()
}
