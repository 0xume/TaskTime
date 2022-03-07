//
//  AssetTests.swift
//  TaskTimeTests
//
//  Created by Andrew Ushakov on 3/6/22.
//

import XCTest
@testable import TaskTime

class AssetTests: XCTestCase {
    func testColorsExist() {
        for color in Project.colors {
            XCTAssertNotNil(UIColor(named: color), "Failed to load color '\(color)' from asset catalog.")
        }
    }
    func testJSONLoadsCorrectly() {
        XCTAssertTrue(Award.allAwards.isEmpty == false, "Failed to load awards from JSON.")
    }
}
