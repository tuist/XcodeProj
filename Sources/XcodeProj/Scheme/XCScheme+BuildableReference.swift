import AEXML
import Foundation

public extension XCScheme {
    final class BuildableReference: Equatable, Hashable {
        // MARK: - Attributes

        public var referencedContainer: String

        private enum Blueprint: Equatable {
            case reference(PBXObjectReference)
            case string(String)

            var string: String {
                switch self {
                case let .reference(object): object.value
                case let .string(string): string
                }
            }
        }

        public func setBlueprint(_ object: PBXObject) {
            blueprint = .reference(object.reference)
        }

        private var blueprint: Blueprint?
        public var blueprintIdentifier: String? {
            blueprint?.string
        }

        public var buildableName: String
        public var buildableIdentifier: String
        public var blueprintName: String

        // MARK: - Init

        public init(referencedContainer: String,
                    blueprint: PBXObject?,
                    buildableName: String,
                    blueprintName: String,
                    buildableIdentifier: String = "primary") {
            self.referencedContainer = referencedContainer
            self.blueprint = blueprint.map { Blueprint.reference($0.reference) }
            self.buildableName = buildableName
            self.buildableIdentifier = buildableIdentifier
            self.blueprintName = blueprintName
        }

        public init(referencedContainer: String,
                    blueprintIdentifier: String?,
                    buildableName: String,
                    blueprintName: String,
                    buildableIdentifier: String = "primary") {
            self.referencedContainer = referencedContainer
            blueprint = blueprintIdentifier.map(Blueprint.string)
            self.buildableName = buildableName
            self.buildableIdentifier = buildableIdentifier
            self.blueprintName = blueprintName
        }

        // MARK: - XML

        init(element: AEXMLElement) throws {
            guard let buildableIdentifier = element.attributes["BuildableIdentifier"] else {
                throw XCSchemeError.missing(property: "BuildableIdentifier")
            }
            guard let buildableName = element.attributes["BuildableName"] else {
                throw XCSchemeError.missing(property: "BuildableName")
            }
            guard let referencedContainer = element.attributes["ReferencedContainer"] else {
                throw XCSchemeError.missing(property: "ReferencedContainer")
            }
            self.buildableIdentifier = buildableIdentifier
            let blueprintIdentifier = element.attributes["BlueprintIdentifier"]
            blueprint = blueprintIdentifier.map(Blueprint.string)
            self.buildableName = buildableName
            // Some schemes have no BlueprintName, and Xcode accepts them.
            blueprintName = element.attributes["BlueprintName"] ?? ""
            self.referencedContainer = referencedContainer
        }

        func xmlElement() -> AEXMLElement {
            var attributes: [String: String] = [
                "BuildableIdentifier": buildableIdentifier,
                "BuildableName": buildableName,
                "ReferencedContainer": referencedContainer,
            ]
            if !blueprintName.isEmpty {
                attributes["BlueprintName"] = blueprintName
            }
            if let blueprintIdentifier = blueprint?.string {
                attributes["BlueprintIdentifier"] = blueprintIdentifier
            }
            return AEXMLElement(name: "BuildableReference",
                                value: nil,
                                attributes: attributes)
        }

        // MARK: - Equatable

        public static func == (lhs: BuildableReference, rhs: BuildableReference) -> Bool {
            lhs.referencedContainer == rhs.referencedContainer &&
                lhs.blueprintIdentifier == rhs.blueprintIdentifier &&
                lhs.buildableName == rhs.buildableName &&
                lhs.blueprint == rhs.blueprint &&
                lhs.blueprintName == rhs.blueprintName
        }

        // MARK: - Hashable

        public func hash(into hasher: inout Hasher) {
            hasher.combine(referencedContainer)
            hasher.combine(blueprintIdentifier)
            hasher.combine(buildableName)
            hasher.combine(blueprintName)
        }
    }
}
