import SwiftUI
import FirebaseDatabase
import FirebaseAuth
import CoreImage.CIFilterBuiltins

struct ContentView: View {
    
    @State private var claveQR = ""
    @State private var yaGeneroQR = false
    
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false
    
    let context = CIContext()
    let filter = CIFilter.qrCodeGenerator()
    
    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()
            
            VStack(spacing: 24) {
                
                Spacer()
                
                Image(systemName: "qrcode.viewfinder")
                    .font(.system(size: 70))
                    .foregroundColor(AppTheme.primary)
                
                Text("Generar boleto QR")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(AppTheme.primary)
                    .multilineTextAlignment(.center)
                
                VStack(spacing: 18) {
                    
                    if yaGeneroQR {
                        Image(uiImage: generarImagenQR(texto: claveQR))
                            .interpolation(.none)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 240, height: 240)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(16)
                            .shadow(radius: 4)
                        
                        Text("Clave: \(claveQR)")
                            .font(.headline)
                            .foregroundColor(AppTheme.primary)
                    } else {
                        Image(systemName: "ticket")
                            .font(.system(size: 90))
                            .foregroundColor(AppTheme.secondary.opacity(0.5))
                            .frame(width: 240, height: 240)
                            .background(Color.white)
                            .cornerRadius(16)
                            .shadow(radius: 4)
                        
                        Text("Presiona el botón para generar tu boleto.")
                            .font(.subheadline)
                            .foregroundColor(AppTheme.secondary)
                            .multilineTextAlignment(.center)
                    }
                    
                    Button("Generar código QR") {
                        buscarClaveDisponible()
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
    
    func buscarClaveDisponible() {
        let ref = Database.database().reference().child("claves")
        
        ref.observeSingleEvent(of: .value) { snapshot in
            
            var encontroClave = false
            
            for child in snapshot.children {
                
                guard let snap = child as? DataSnapshot else { continue }
                guard let data = snap.value as? [String: Any] else { continue }
                
                let status = data["status"] as? String ?? ""
                
                if status == "disponible" {
                    
                    encontroClave = true
                    claveQR = snap.key
                    yaGeneroQR = true
                    
                    let nuevosDatos: [String: Any] = [
                        "status": "QR generado",
                        "usuario": Auth.auth().currentUser?.uid ?? "sin_usuario"
                    ]
                    
                    ref.child(snap.key).updateChildValues(nuevosDatos) { error, _ in
                        if let error = error {
                            alertTitle = "Error"
                            alertMessage = error.localizedDescription
                        } else {
                            alertTitle = "QR generado"
                            alertMessage = "Tu boleto QR se generó correctamente."
                        }
                        
                        showAlert = true
                    }
                    
                    break
                }
            }
            
            if !encontroClave {
                yaGeneroQR = false
                claveQR = ""
                alertTitle = "Sin claves disponibles"
                alertMessage = "No hay boletos disponibles para generar."
                showAlert = true
            }
        }
    }
    
    func generarImagenQR(texto: String) -> UIImage {
        filter.message = Data(texto.utf8)
        
        if let outputImage = filter.outputImage {
            let transform = CGAffineTransform(scaleX: 10, y: 10)
            let scaledImage = outputImage.transformed(by: transform)
            
            if let cgImage = context.createCGImage(scaledImage, from: scaledImage.extent) {
                return UIImage(cgImage: cgImage)
            }
        }
        
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
}

#Preview {
    ContentView()
}
