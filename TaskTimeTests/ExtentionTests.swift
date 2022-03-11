//
//  ExtentionTests.swift
//  TaskTimeTests
//
//  Created by Andrew Ushakov on 3/9/22.
//

import XCTest
import SwiftUI
@testable import TaskTime

class ExtentionTests: XCTestCase {
    func testSequenceKeyPathSortingSelf() {
        // Given
        let items = [1, 5, 2, 6, 8]

        // When
        let sortedItems = items.sorted(by: \.self)

        // Then
        XCTAssertEqual(sortedItems, [1, 2, 5, 6, 8], "The sorted numbers mush be ascending.")
    }

    func testsSequenceKeyPathSortingCustom() {
        // Given
        struct Example: Equatable {
            let number: String
        }

        let example1 = Example(number: "1")
        let example2 = Example(number: "2")
        let example3 = Example(number: "3")
        let array = [example1, example2, example3]

        // When
        let sortedArray = array.sorted(by: \.number) {
            $0 > $1
        }

        // Then
        XCTAssertEqual(sortedArray, [example3, example2, example1], "Reverse sorting should yield 3, 2, 1.")
    }

    func testBundleDecodingAwards() {
        let awards = Bundle.main.decode([Award].self, from: "Awards.json")
        XCTAssertFalse(awards.isEmpty, "Award.json should decode to a non-empty array.")
    }

    func testDecodingString() {
        // Given
        let bundle = Bundle(for: ExtentionTests.self)

        // When
        let data = bundle.decode(String.self, from: "DecodableString.json")

        // Then
        XCTAssertEqual(
            data,
            "The rain in Spain falls mainly on the Spaniards.",
            "The string should match the content of DecodingString.json."
        )
    }

    func testDecodingDictionary() {
        // Given
        let bundle = Bundle(for: ExtentionTests.self)

        // When
        let data = bundle.decode([String: Int].self, from: "DecodableDictionary.json")

        // Then
        XCTAssertEqual(data.count, 3, "There should be 3 items in DecodableDicionary.json")
        XCTAssertEqual(data["One"], 1, "The dictionary should contain Int to String mappings.")
    }

    func testBindingOnChangeCallsFunction() {
        // Given
        var onChangeFunctionRun = false

        func exampleFunctionToCall() {
            onChangeFunctionRun = true
        }

        var storedValue = ""
        let binding = Binding(
            get: { storedValue },
            set: { storedValue = $0 }
        )

        let changedBinding = binding.onChange(exampleFunctionToCall)

        // When
        changedBinding.wrappedValue = "Test"

        // Then
        XCTAssertTrue(onChangeFunctionRun, "The onChange() function was not run.")
    }
}
