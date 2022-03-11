//
//  PerformanceTests.swift
//  TaskTimeTests
//
//  Created by Andrew Ushakov on 3/10/22.
//

import XCTest
@testable import TaskTime

class PerformanceTests: BaseTestCase {
    func testAwardCalculationPerformance() throws {
        for _ in 1...100 {
            try dataController.createSampleData()
        }

        let awards = Array(repeating: Award.allAwards, count: 25).joined()
        XCTAssertEqual(awards.count, 500, "This checks the awards count is constant. Change this if you add awards.")

        measure {
            _ = awards.filter(dataController.hasEarned).count
        }
    }
}
