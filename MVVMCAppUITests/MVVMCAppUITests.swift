//
//  MVVMCAppUITests.swift
//  MVVMCAppUITests
//
//  Created by Lawrence Zeng on 2026-08-13.
//

import XCTest

final class MVVMCAppUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    override func tearDownWithError() throws {
    }

    @MainActor
    func testTapProductNavigatesToDetail() throws {
        let app = XCUIApplication()
        app.launch()

        // Wait for product list to load
        let firstCell = app.buttons.matching(NSPredicate(format: "label CONTAINS[c] '$'")).firstMatch
        XCTAssertTrue(firstCell.waitForExistence(timeout: 10), "Expected catalog items to load from API")

        // Tap on first product
        firstCell.tap()

        // Verify Product Details screen appears
        let detailsNavTitle = app.staticTexts["Product Details"]
        let addToCartButton = app.buttons["Add to Cart & Checkout"]

        XCTAssertTrue(detailsNavTitle.waitForExistence(timeout: 5) || addToCartButton.waitForExistence(timeout: 5), "Expected Product Details view to be visible after tap")
    }

    @MainActor
    func testExample() throws {
        let app = XCUIApplication()
        app.launch()
    }

    @MainActor
    func testLaunchPerformance() throws {
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
