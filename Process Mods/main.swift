import Foundation
import Yams

func logHelp() {
    print("""
        Two usages:
        
        1. Log all mods in an r2modman profile:
            Example:
            \(CommandLine.arguments[0]) path/to/mods.yml
            Output:
            BepInEx-BepInExPack
            Berogim-LoadingScreen
            ...
        
        2. Log common mods between any given number of r2modman profiles:
            Example:
            \(CommandLine.arguments[0]) path/to/first/mods.yml path/to/second/mods.yml ...
            Output:
            BepInEx-BepInExPack
            Berogim-LoadingScreen
            ...
        """)
}

switch CommandLine.arguments.count {
case ...1:
    print("Improper usage.")
    logHelp()
    exit(1)
default:
    print("Working with \(CommandLine.arguments.count - 1) modpacks...")
    let modNamesSets = (1..<CommandLine.arguments.count)
        .map { CommandLine.arguments[$0] }
        .map { URL(filePath: $0) }
        .map { getModEntries(from: $0) }
        .map { Set($0.map(\.name)) }
    
    var sharedModNames = modNamesSets[0]
    for modNamesSet in modNamesSets.dropFirst() {
        sharedModNames.formIntersection(modNamesSet)
    }
    
    print(sharedModNames.sorted().joined(separator: "\n"))
}


func getModEntries(from fileURL: URL) -> [ModEntry] {
    guard let fileData = FileManager.default.contents(atPath: fileURL.path(percentEncoded: false)) else {
        print("Unable to read contents of file at \(fileURL.path(percentEncoded: false)). Exiting")
        exit(2)
    }
    
    do {
        return try YAMLDecoder().decode([ModEntry].self, from: fileData)
    } catch {
        print("Unable to parse YAML from contents of file at \(fileURL.path(percentEncoded: false))")
        print("Error: \(error)")
        exit(3)
    }
}
