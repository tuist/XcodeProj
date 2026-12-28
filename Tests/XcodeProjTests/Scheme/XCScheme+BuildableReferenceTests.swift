import AEXML
import XCTest
@testable import XcodeProj

final class XCSchemeBuildableReferenceTests: XCTestCase {
    func test_hash() throws {
        // Values that are equal must generate the same hash value
        let aBuildRef = XCScheme.BuildableReference(
            referencedContainer: "container ref",
            blueprint: nil,
            buildableName: "buildable name",
            blueprintName: "blueprint name"
        )
        let bBuildRef = XCScheme.BuildableReference(
            referencedContainer: "container ref",
            blueprint: nil,
            buildableName: "buildable name",
            blueprintName: "blueprint name"
        )
        XCTAssertEqual(aBuildRef, bBuildRef)

        let buildRefs: Set<XCScheme.BuildableReference> = [aBuildRef]
        XCTAssertTrue(buildRefs.contains(bBuildRef))
    }

    func test_buildableReferenceWithoutBlueprintName_isReadAndWrittenWithoutIt() throws {
        // Given
        let element = AEXMLElement(name: "BuildableReference", attributes: [
            "BuildableIdentifier": "primary",
            "BuildableName": "App.app",
            "ReferencedContainer": "container:App.xcodeproj",
        ])

        // When
        let subject = try XCScheme.BuildableReference(element: element)

        // Then
        XCTAssertEqual(subject.blueprintName, "")
        XCTAssertNil(subject.xmlElement().attributes["BlueprintName"])
    }
}
