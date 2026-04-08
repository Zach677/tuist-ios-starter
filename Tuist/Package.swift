// swift-tools-version: 6.0
import PackageDescription

#if TUIST
    import struct ProjectDescription.PackageSettings

    let packageSettings = PackageSettings(
        productTypes: [:]
    )
#endif

let package = Package(
    name: "__PROJECT_NAME__",
    dependencies: [
        // Add dependencies here when your generated project needs them.
    ]
)
