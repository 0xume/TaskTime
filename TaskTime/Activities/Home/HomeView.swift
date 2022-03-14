//
//  HomeView.swift
//  TaskTime
//
//  Created by Andrew Ushakov on 12/31/21.
//

import CoreData
import SwiftUI

struct HomeView: View {
    static let tag: String? = "Home"
    var projectRows: [GridItem] {
        [GridItem(.fixed(100))]
    }

    @StateObject var viewModel: ViewModel

    init(dataController: DataController) {
        let viewModel = ViewModel(dataController: dataController)
        _viewModel = StateObject(wrappedValue: viewModel)

    }
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        LazyHGrid(rows: projectRows) {
                            ForEach(viewModel.projects, content: ProjectSummaryView.init)
                        }.padding([.horizontal, .top])
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    VStack(alignment: .leading) {
                        ItemListView(title: "Up newx", items: viewModel.upNext)
                        ItemListView(title: "More to explore", items: viewModel.moreToExplore)
                    }
                    .padding(.horizontal)
                }
            }.background(Color.systemGroupedBackground.ignoresSafeArea())
            .navigationTitle("Home")
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView(dataController: .preview)
    }
}

/* Button("Add Data") {
    dataController.deleteAll()
    try? dataController.createSampleData()
} */
