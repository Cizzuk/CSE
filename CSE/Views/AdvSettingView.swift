//
//  AdvSettingView.swift
//  CSE
//
//  Created by Cizzuk on 2024/09/21.
//

import SwiftUI

struct AdvSettingView: View {
    //Load advanced settings
    @AppStorage("needFirstTutorial", store: userDefaults) private var needFirstTutorial: Bool = true
    @AppStorage("adv_disablechecker", store: userDefaults) private var disablechecker: Bool = false
    @AppStorage("adv_ignoreSafariSettings", store: userDefaults) private var ignoreSafariSettings: Bool = false
    @AppStorage("adv_ignoreFocusFilter", store: userDefaults) private var ignoreFocusFilter: Bool = false
    @AppStorage("adv_disableEditSEFromShortcuts", store: userDefaults) private var disableEditSEFromShortcuts: Bool = false
    @AppStorage("adv_disableGetSEFromShortcuts", store: userDefaults) private var disableGetSEFromShortcuts: Bool = false
    @AppStorage("adv_overrideRegion", store: userDefaults) private var overrideRegion: String = ""
    @State private var allowReset: Bool = false

    var body: some View {
        List {
            Section {
                Button("Reset All Advanced Settings") {
                    disablechecker = false
                    ignoreSafariSettings = false
                    ignoreFocusFilter = false
                    disableEditSEFromShortcuts = false
                    disableGetSEFromShortcuts = false
                    overrideRegion = ""
                    allowReset = false
                }
            }

            Section {
                Button("Redo First Tutorial") {
                    needFirstTutorial = true
                }
            }

            Section {
                Toggle("Disable Checker", isOn: $disablechecker)
                    .tint(.dropblue)
            } footer: {
                Text("CSE will not check that you have searched from the search bar.")
            }

            Section {
                Toggle("Ignore Safari Settings", isOn: $ignoreSafariSettings)
                    .tint(.dropblue)
            } footer: {
                Text("CSE will ignore Safari Settings and detect the URLs of all Safari search engines.")
            }

            Section {
                Toggle("Ignore Focus Filter", isOn: $ignoreFocusFilter)
                    .tint(.dropblue)
            }

            Section {
                Toggle("Disable Editing Search Engine Settings from Shortcuts", isOn: $disableEditSEFromShortcuts)
                    .tint(.dropblue)
            }

            Section {
                Toggle("Disable Getting Search Engine Settings from Shortcuts", isOn: $disableGetSEFromShortcuts)
                    .tint(.dropblue)
            }

            Section {
                HStack {
                    Text("Override Region")
                    Spacer()
                    TextField("Region Code", text: $overrideRegion, prompt: Text(currentRegion ?? "US"))
                        .textInputAutocapitalization(.characters)
                        .disableAutocorrection(true)
                        .keyboardType(.asciiCapable)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .multilineTextAlignment(.trailing)
                        .submitLabel(.done)
                }
            } footer: {
                Text("Overrides the device's region settings when detecting Safari search engines. Blank to disable.")
            }

            Section {
                Toggle("Enable Reset Buttons", isOn: $allowReset)
                    .tint(.dropblue)
                Button(action: { AppInitializer.resetCSE(target: .defaultCSE) }) {
                    Text("Reset Default Search Engine")
                }
                .disabled(!allowReset)
                Button(action: { AppInitializer.resetCSE(target: .privateCSE) }) {
                    Text("Reset Private Search Engine")
                }
                .disabled(!allowReset)
                Button(action: { AppInitializer.resetCSE(target: .quickCSE) }) {
                    Text("Reset Quick Search Engines")
                }
                .disabled(!allowReset)
                Button(action: { AppInitializer.resetCSE(target: .all) }) {
                    Text("Reset All Custom Search Engines")
                }
                .disabled(!allowReset)
            } footer: {
                Text("Existing data will be deleted")
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Advanced Settings")
    }
}
