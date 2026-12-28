import AEXML
import Foundation
import PathKit
import XCTest
@testable import XcodeProj

final class XcodeFormatForbiddenCharacterTests: XCTestCase {
    private static let forbiddenScalars: [Unicode.Scalar] = {
        var scalars: [Unicode.Scalar] = []
        for code in 0x0000 ... 0x0008 {
            scalars.append(Unicode.Scalar(code)!)
        }
        scalars.append(Unicode.Scalar(0x000B)!)
        scalars.append(Unicode.Scalar(0x000C)!)
        for code in 0x000E ... 0x001F {
            scalars.append(Unicode.Scalar(code)!)
        }
        scalars.append(Unicode.Scalar(0xFFFE)!)
        scalars.append(Unicode.Scalar(0xFFFF)!)
        return scalars
    }()

    func test_schemeWithControlCharacterInAttributeAndScriptTextRoundTrips() throws {
        try withTemporaryDirectory { dir in
            let launch = XCScheme.LaunchAction(
                runnable: nil,
                buildConfiguration: "Debug",
                environmentVariables: [
                    XCScheme.EnvironmentVariable(
                        variable: "PROMPT",
                        value: "\u{1B}[31m$ \u{1B}[0m",
                        enabled: true
                    ),
                ]
            )
            let preAction = XCScheme.ExecutionAction(
                scriptText: "echo \u{1B}[32mok\u{1B}[0m\n",
                title: "Pre"
            )
            let buildAction = XCScheme.BuildAction(preActions: [preAction])
            let scheme = XCScheme(
                name: "App",
                lastUpgradeVersion: "2600",
                version: "1.7",
                buildAction: buildAction,
                launchAction: launch
            )
            let path = dir + "App.xcscheme"
            try scheme.write(path: path, override: true)

            let parsed = try XCScheme(path: path)
            let envValue = parsed.launchAction?.environmentVariables?.first?.value
            XCTAssertEqual(envValue, "\u{FFFD}[31m$ \u{FFFD}[0m")

            let scriptText = parsed.buildAction?.preActions.first?.scriptText
            XCTAssertEqual(scriptText, "echo \u{FFFD}[32mok\u{FFFD}[0m\n")
        }
    }

    func test_workspaceDataWithControlCharacterInFileRefRoundTrips() throws {
        try withTemporaryDirectory { dir in
            let fileRef = XCWorkspaceDataFileRef(location: .group("a\u{1}b.swift"))
            let workspace = XCWorkspaceData(children: [.file(fileRef)])
            let path = dir + "contents.xcworkspacedata"
            try workspace.write(path: path, override: true)

            let parsed = try XCWorkspaceData(path: path)
            XCTAssertEqual(
                parsed.children,
                [.file(XCWorkspaceDataFileRef(location: .group("a\u{FFFD}b.swift")))]
            )
        }
    }

    func test_allForbiddenXML10ScalarsAreReplacedInAttributes() throws {
        XCTAssertEqual(Self.forbiddenScalars.count, 31)

        for scalar in Self.forbiddenScalars {
            let hex = String(scalar.value, radix: 16, uppercase: true)
            let document = AEXMLDocument()
            let root = document.addChild(name: "Root")
            root.attributes = ["value": "a\(String(scalar))b"]

            let xml = document.xmlXcodeFormat
            XCTAssertFalse(
                xml.unicodeScalars.contains(scalar),
                "Raw forbidden scalar U+\(hex) leaked into attribute XML"
            )

            let parsed = try AEXMLDocument(xml: xml)
            XCTAssertEqual(
                parsed.root.attributes["value"],
                "a\u{FFFD}b",
                "Forbidden scalar U+\(hex) did not round-trip as U+FFFD"
            )
        }
    }

    func test_allForbiddenXML10ScalarsAreReplacedInElementText() throws {
        for scalar in Self.forbiddenScalars {
            let hex = String(scalar.value, radix: 16, uppercase: true)
            let document = AEXMLDocument()
            let root = document.addChild(name: "Root")
            root.addChild(name: "Item", value: "a\(String(scalar))b")

            let xml = document.xmlXcodeFormat
            XCTAssertFalse(
                xml.unicodeScalars.contains(scalar),
                "Raw forbidden scalar U+\(hex) leaked into element text XML"
            )
            XCTAssertTrue(
                xml.contains("a\u{FFFD}b"),
                "Forbidden scalar U+\(hex) was not replaced with U+FFFD in element text XML"
            )

            let parsed = try AEXMLDocument(xml: xml)
            XCTAssertNotNil(parsed.root["Item"].value)
        }
    }

    func test_validXMLCharactersAndWhitespaceArePreserved() throws {
        let value = "a&b <c> 'd' \"e\"\tf\ng\rh"
        let document = AEXMLDocument()
        let root = document.addChild(name: "Root")
        root.attributes = ["value": value]

        let xml = document.xmlXcodeFormat
        let parsed = try AEXMLDocument(xml: xml)
        XCTAssertEqual(parsed.root.attributes["value"], value)
    }
}
