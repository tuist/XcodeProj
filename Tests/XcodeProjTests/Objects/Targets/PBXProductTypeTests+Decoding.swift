#if os(macOS) || (os(Linux) && compiler(>=6.1))

    import Foundation
    import XcodeProj
    import XCTest

    extension PBXProductTypeTests {
        /// Decoding a `project.pbxproj` fails as a whole when a native target names
        /// a product type the enum does not know, so each type Xcode 27.2 defines in
        /// its `.xcspec` files is decoded from a real project file.
        func test_projectWithXcodeDefinedProductType_decodes() throws {
            let productTypes: [PBXProductType] = [
                .tvBroadcastExtension,
                .pluginKitPlugin,
                .spotlightImporter,
                .kernelExtension,
                .ioKitKernelExtension,
                .externalTestBundle,
                .inAppPurchaseContent,
                .objectFile,
                .swiftPMTestRunner,
                .javaApplication,
                .javaTool,
                .javaArchive,
            ]
            let project = try XCTUnwrap(String(bytes: iosProjectData(), encoding: .utf8))
            let application = #"productType = "com.apple.product-type.application";"#
            XCTAssertTrue(project.contains(application))

            for productType in productTypes {
                let data = Data(project.replacingOccurrences(
                    of: application,
                    with: #"productType = "\#(productType.rawValue)";"#
                ).utf8)
                let proj = try PBXProj(data: data)
                let target = proj.rootObject?.targets.first { $0.name == "iOS" }
                XCTAssertEqual(target?.productType, productType, "\(productType.rawValue)")
            }
        }
    }
#endif
