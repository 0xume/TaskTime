//
//  Binding-OnChange.swift
//  TaskTime
//
//  Created by Andrew Ushakov on 1/2/22.
//

import SwiftUI

extension Binding {
    func onChange(_ handler: @escaping () -> Void) -> Binding<Value> {
        Binding {
            self.wrappedValue
        } set: { newValue in
            self.wrappedValue = newValue
            handler()
        }

    }
}
