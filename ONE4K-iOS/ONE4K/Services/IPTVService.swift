import Foundation

/// Placeholder for the official service integration.
/// Do not add subscription codes, passwords, private tokens, or account data here.
/// The original APK's request format and authentication response must be understood
/// before implementing this service.
final class IPTVService {
    static let shared = IPTVService()

    private init() {}

    func validateActivationCode(_ code: String) async throws -> Bool {
        guard !code.isEmpty, code.allSatisfy(\.isNumber) else {
            throw IPTVServiceError.invalidCode
        }

        throw IPTVServiceError.notConfigured
    }
}

enum IPTVServiceError: LocalizedError {
    case invalidCode
    case notConfigured

    var errorDescription: String? {
        switch self {
        case .invalidCode:
            return "Enter a valid numeric activation code."
        case .notConfigured:
            return "The service API has not been integrated yet."
        }
    }
}
