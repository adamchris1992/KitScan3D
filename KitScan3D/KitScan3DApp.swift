import SwiftUI

@main
struct KitScan3DApp: App {
    @StateObject private var logger = DiagnosticsLogger.shared

    var body: some Scene {
        WindowGroup {
            if ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] == nil {
                ContentView()
                    .environmentObject(logger)
                    .preferredColorScheme(.dark)
            } else {
                EmptyView()
            }
        }
    }
}
