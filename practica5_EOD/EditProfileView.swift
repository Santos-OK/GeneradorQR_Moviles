import SwiftUI
import FirebaseAuth
import FirebaseDatabase

struct EditProfileView: View {
    
    @State private var nombre = ""
    @State private var apellido = ""
    @State private var carrera = ""
    @State private var semestre = ""
    @State private var nuevoEmail = ""
    @State private var nuevaPassword = ""
    
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false
    
    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 75))
                        .foregroundColor(AppTheme.primary)
                        .padding(.top, 30)
                    
                    Text("Editar cuenta")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(AppTheme.primary)
                    
                    VStack(spacing: 14) {
                        
                        TextField("Nombre", text: $nombre)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Apellido", text: $apellido)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Carrera", text: $carrera)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Semestre", text: $semestre)
                            .textFieldStyle(.roundedBorder)
                        
                        Button("Guardar datos") {
                            guardarDatos()
                        }
                        .buttonStyle(PrimaryButtonStyle())
                    }
                    .padding()
                    .background(AppTheme.card)
                    .cornerRadius(18)
                    .shadow(radius: 6)
                    
                    VStack(spacing: 14) {
                        
                        Text("Datos de acceso")
                            .font(.headline)
                            .foregroundColor(AppTheme.primary)
                        
                        TextField("Nuevo email", text: $nuevoEmail)
                            .textFieldStyle(.roundedBorder)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.emailAddress)
                        
                        Button("Actualizar email") {
                            actualizarEmail()
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        
                        SecureField("Nueva contraseña", text: $nuevaPassword)
                            .textFieldStyle(.roundedBorder)
                        
                        Button("Actualizar contraseña") {
                            actualizarPassword()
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
        .onAppear {
            cargarDatos()
        }
        .alert(alertTitle, isPresented: $showAlert) {
            Button("Aceptar", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }
    
    func cargarDatos() {
        guard let uid = Auth.auth().currentUser?.uid else {
            alertTitle = "Error"
            alertMessage = "No hay usuario activo."
            showAlert = true
            return
        }
        
        Database.database().reference()
            .child("usuario")
            .child(uid)
            .observeSingleEvent(of: .value) { snapshot in
                
                if let datos = snapshot.value as? [String: Any] {
                    nombre = datos["nombre"] as? String ?? ""
                    apellido = datos["apellido"] as? String ?? ""
                    carrera = datos["carrera"] as? String ?? ""
                    semestre = datos["semestre"] as? String ?? ""
                    nuevoEmail = datos["email"] as? String ?? ""
                }
            }
    }
    
    func guardarDatos() {
        guard let uid = Auth.auth().currentUser?.uid else {
            alertTitle = "Error"
            alertMessage = "No hay usuario activo."
            showAlert = true
            return
        }
        
        if nombre.isEmpty || apellido.isEmpty || carrera.isEmpty || semestre.isEmpty {
            alertTitle = "Datos incompletos"
            alertMessage = "Llena todos los datos antes de guardar."
            showAlert = true
            return
        }
        
        let datosUsuario: [String: Any] = [
            "nombre": nombre,
            "apellido": apellido,
            "carrera": carrera,
            "semestre": semestre,
            "email": nuevoEmail
        ]
        
        Database.database().reference()
            .child("usuario")
            .child(uid)
            .updateChildValues(datosUsuario) { error, _ in
                
                if let error = error {
                    alertTitle = "Error"
                    alertMessage = error.localizedDescription
                } else {
                    alertTitle = "Datos guardados"
                    alertMessage = "Tu información se actualizó correctamente."
                }
                
                showAlert = true
            }
    }
    
    func actualizarEmail() {
        guard let user = Auth.auth().currentUser else {
            alertTitle = "Error"
            alertMessage = "No hay usuario activo."
            showAlert = true
            return
        }
        
        if nuevoEmail.isEmpty {
            alertTitle = "Correo vacío"
            alertMessage = "Escribe el nuevo correo."
            showAlert = true
            return
        }
        
        user.updateEmail(to: nuevoEmail) { error in
            if let error = error {
                alertTitle = "Error al actualizar email"
                alertMessage = firebaseErrorMessage(error)
            } else {
                guardarDatos()
                alertTitle = "Email actualizado"
                alertMessage = "Tu email se actualizó correctamente."
            }
            
            showAlert = true
        }
    }
    
    func actualizarPassword() {
        guard let user = Auth.auth().currentUser else {
            alertTitle = "Error"
            alertMessage = "No hay usuario activo."
            showAlert = true
            return
        }
        
        if nuevaPassword.isEmpty {
            alertTitle = "Contraseña vacía"
            alertMessage = "Escribe la nueva contraseña."
            showAlert = true
            return
        }
        
        user.updatePassword(to: nuevaPassword) { error in
            if let error = error {
                alertTitle = "Error al actualizar contraseña"
                alertMessage = firebaseErrorMessage(error)
            } else {
                alertTitle = "Contraseña actualizada"
                alertMessage = "Tu contraseña se actualizó correctamente."
                nuevaPassword = ""
            }
            
            showAlert = true
        }
    }
}

#Preview {
    EditProfileView()
}
