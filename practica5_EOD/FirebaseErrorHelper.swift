import Foundation
import FirebaseAuth

func firebaseErrorMessage(_ error: Error) -> String {
    let nsError = error as NSError
    
    switch nsError.code {
    case AuthErrorCode.invalidEmail.rawValue:
        return "El correo no tiene un formato válido."
        
    case AuthErrorCode.wrongPassword.rawValue:
        return "La contraseña es incorrecta."
        
    case AuthErrorCode.userNotFound.rawValue:
        return "El usuario no existe."
        
    case AuthErrorCode.emailAlreadyInUse.rawValue:
        return "Este correo ya está registrado."
        
    case AuthErrorCode.weakPassword.rawValue:
        return "La contraseña debe tener al menos 6 caracteres."
        
    case AuthErrorCode.missingEmail.rawValue:
        return "Escribe tu correo electrónico."
        
    case AuthErrorCode.networkError.rawValue:
        return "Hay un problema de conexión. Revisa tu internet."
        
    case AuthErrorCode.tooManyRequests.rawValue:
        return "Demasiados intentos. Espera un momento e intenta de nuevo."
        
    case AuthErrorCode.requiresRecentLogin.rawValue:
        return "Por seguridad, vuelve a iniciar sesión para hacer este cambio."
        
    case AuthErrorCode.invalidCredential.rawValue:
        return "El correo o la contraseña son incorrectos."
        
    default:
        return "Ocurrió un error. Intenta de nuevo."
    }
}
