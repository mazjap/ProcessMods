import Foundation

struct VersionNumber: Codable {
    var major: Int
    var minor: Int
    var patch: Int
}

struct ModEntry: Codable {
    var networkMode: String
    var manifestVersion: Int
    var authorName: String
    var description: String
    var installMode: String
    var dependencies: [String]
    var versionNumber: VersionNumber
    var installedAtTime: Int
    var packageType: String
    var gameVersion: String
    var websiteUrl: URL
    var incompatibilities: [String]
    var name: String
    var loaders: [String]
    var optionalDependencies: [String]
    var displayName: String
    var enabled: Bool
}
