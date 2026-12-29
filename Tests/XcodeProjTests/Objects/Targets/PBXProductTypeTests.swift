import Foundation
import XcodeProj
import XCTest

final class PBXProductTypeTests: XCTestCase {
    func test_none_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.none.rawValue, "")
    }

    func test_application_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.application.rawValue, "com.apple.product-type.application")
    }

    func test_framework_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.framework.rawValue, "com.apple.product-type.framework")
    }

    func test_dynamicLibrary_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.dynamicLibrary.rawValue, "com.apple.product-type.library.dynamic")
    }

    func test_staticLibrary_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.staticLibrary.rawValue, "com.apple.product-type.library.static")
    }

    func test_bundle_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.bundle.rawValue, "com.apple.product-type.bundle")
    }

    func test_unitTestBundle_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.unitTestBundle.rawValue, "com.apple.product-type.bundle.unit-test")
    }

    func test_uiTestBundle_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.uiTestBundle.rawValue, "com.apple.product-type.bundle.ui-testing")
    }

    func test_appExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.appExtension.rawValue, "com.apple.product-type.app-extension")
    }

    func test_extensionKitExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.extensionKitExtension.rawValue, "com.apple.product-type.extensionkit-extension")
    }

    func test_commandLineTool_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.commandLineTool.rawValue, "com.apple.product-type.tool")
    }

    func test_hostBuildTool_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.hostBuildTool.rawValue, "com.apple.product-type.tool.host-build")
        XCTAssertNil(PBXProductType.hostBuildTool.fileExtension)
    }

    func test_watchApp_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.watchApp.rawValue, "com.apple.product-type.application.watchapp")
    }

    func test_watch2App_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.watch2App.rawValue, "com.apple.product-type.application.watchapp2")
    }

    func test_watchExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.watchExtension.rawValue, "com.apple.product-type.watchkit-extension")
    }

    func test_watch2Extension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.watch2Extension.rawValue, "com.apple.product-type.watchkit2-extension")
    }

    func test_tvExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.tvExtension.rawValue, "com.apple.product-type.tv-app-extension")
    }

    func test_messagesApplication_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.messagesApplication.rawValue, "com.apple.product-type.application.messages")
    }

    func test_messagesExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.messagesExtension.rawValue, "com.apple.product-type.app-extension.messages")
    }

    func test_stickerPack_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.stickerPack.rawValue, "com.apple.product-type.app-extension.messages-sticker-pack")
    }

    func test_xpcService_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.xpcService.rawValue, "com.apple.product-type.xpc-service")
    }

    func test_ocUnitTestBundle_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.ocUnitTestBundle.rawValue, "com.apple.product-type.bundle.ocunit-test")
    }

    func test_xcodeExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.xcodeExtension.rawValue, "com.apple.product-type.xcode-extension")
    }

    func test_intentsServiceExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.intentsServiceExtension.rawValue, "com.apple.product-type.app-extension.intents-service")
    }

    func test_appClip_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.onDemandInstallCapableApplication.rawValue, "com.apple.product-type.application.on-demand-install-capable")
    }

    func test_driverExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.driverExtension.rawValue, "com.apple.product-type.driver-extension")
    }

    func test_systemExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.systemExtension.rawValue, "com.apple.product-type.system-extension")
    }

    func test_tvBroadcastExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.tvBroadcastExtension.rawValue, "com.apple.product-type.tv-broadcast-extension")
        XCTAssertEqual(PBXProductType.tvBroadcastExtension.fileExtension, "appex")
    }

    func test_pluginKitPlugin_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.pluginKitPlugin.rawValue, "com.apple.product-type.pluginkit-plugin")
        XCTAssertEqual(PBXProductType.pluginKitPlugin.fileExtension, "pluginkit")
    }

    func test_spotlightImporter_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.spotlightImporter.rawValue, "com.apple.product-type.spotlight-importer")
        XCTAssertEqual(PBXProductType.spotlightImporter.fileExtension, "mdimporter")
    }

    func test_kernelExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.kernelExtension.rawValue, "com.apple.product-type.kernel-extension")
        XCTAssertEqual(PBXProductType.kernelExtension.fileExtension, "kext")
    }

    func test_ioKitKernelExtension_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.ioKitKernelExtension.rawValue, "com.apple.product-type.kernel-extension.iokit")
        XCTAssertEqual(PBXProductType.ioKitKernelExtension.fileExtension, "kext")
    }

    func test_externalTestBundle_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.externalTestBundle.rawValue, "com.apple.product-type.bundle.external-test")
        XCTAssertEqual(PBXProductType.externalTestBundle.fileExtension, "externaltest")
    }

    func test_inAppPurchaseContent_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.inAppPurchaseContent.rawValue, "com.apple.product-type.in-app-purchase-content")
        XCTAssertNil(PBXProductType.inAppPurchaseContent.fileExtension)
    }

    func test_objectFile_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.objectFile.rawValue, "com.apple.product-type.objfile")
        XCTAssertEqual(PBXProductType.objectFile.fileExtension, "o")
    }

    func test_swiftPMTestRunner_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.swiftPMTestRunner.rawValue, "com.apple.product-type.tool.swiftpm-test-runner")
        XCTAssertNil(PBXProductType.swiftPMTestRunner.fileExtension)
    }

    func test_javaApplication_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.javaApplication.rawValue, "com.apple.product-type.application.java")
        XCTAssertEqual(PBXProductType.javaApplication.fileExtension, "app")
    }

    func test_javaTool_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.javaTool.rawValue, "com.apple.product-type.tool.java")
        XCTAssertEqual(PBXProductType.javaTool.fileExtension, "jar")
    }

    func test_javaArchive_hasTheRightValue() {
        XCTAssertEqual(PBXProductType.javaArchive.rawValue, "com.apple.product-type.library.java.archive")
        XCTAssertEqual(PBXProductType.javaArchive.fileExtension, "jar")
    }
}
