//
//  ProjectHeader.swift
//  TaskTime
//
//  Created by Andrew Ushakov on 1/4/22.
//

import SwiftUI

struct ProjectHeaderView: View {
    @ObservedObject var project: Project

    var body: some View {
            NavigationLink {
                EditProjectView(project: project)
            } label: {
                HStack {
                    VStack(alignment: .leading) {
                        Text(project.projectTitle)
                            .foregroundColor(.secondary)

                        Spacer()

                        ProgressView(value: project.completionAmount)
                            .accentColor(Color(project.projectColor))
                    }
                Image(systemName: "square.and.pencil")
                    .imageScale(.large)
            }
        }.padding(.bottom, 10)
            .accessibilityElement(children: .combine)
    }
}

struct ProjectHeaderView_Previews: PreviewProvider {
    static var previews: some View {
        ProjectHeaderView(project: Project.example)
    }
}
