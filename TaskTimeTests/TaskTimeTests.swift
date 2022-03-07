//
//  TaskTimeTests.swift
//  TaskTimeTests
//
//  Created by Andrew Ushakov on 3/6/22.
//

import CoreData
import XCTest
@testable import TaskTime

class BaseTestCase: XCTestCase {
    var dataController: DataController!
    var managedObjectContext: NSManagedObjectContext!

    override func setUpWithError() throws {
        dataController = DataController(inMemory: true)
        managedObjectContext = dataController.container.viewContext
    }
}
