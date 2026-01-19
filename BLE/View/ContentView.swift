//////
//////  ContentView.swift
//////  BLE
//////
//////  Created by KBS on 1/16/26.
//////
/////
import SwiftUI
import CoreBluetooth

struct ContentView: View {

    @StateObject var viewModel = BLEScannerViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {

                Button(action: {
                    viewModel.startScan()
                }) {
                    HStack {
                        Image(systemName: "antenna.radiowaves.left.and.right")
                        Text("Start Scanning")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(colors: [.blue, .purple],
                                       startPoint: .leading,
                                       endPoint: .trailing)
                    )
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding(.horizontal)

                SectionHeader(title: "Discovered Devices", icon: "dot.radiowaves.left.and.right")

                if viewModel.discoveredDevices.isEmpty {
                    EmptyStateView(text: "No devices found yet")
                } else {
                    List(viewModel.discoveredDevices, id: \.identifier) { device in
                        DeviceRow(
                            name: device.name ?? String(device.identifier.uuidString.prefix(8)),
                            actionTitle: "Connect",
                            actionColor: .blue
                        ) {
                            viewModel.connect(to: device)
                        }
                    }
                    .listStyle(.insetGrouped)
                }

                Divider()

                SectionHeader(title: "Connected Devices", icon: "link")

                if viewModel.connectedDevices.isEmpty {
                    EmptyStateView(text: "No connected devices")
                } else {
                    List(viewModel.connectedDevices, id: \.identifier) { device in
                        DeviceRow(
                            name: device.name ?? String(device.identifier.uuidString.prefix(8)),
                            actionTitle: "Connected",
                            actionColor: .green,
                            isDisabled: true
                        ) { }
                    }
                    .listStyle(.insetGrouped)
                }

                Spacer()
            }
            .navigationTitle("Multiple BLE Scanner")
        }
    }
}

// MARK: - Reusable UI Components

struct SectionHeader: View {
    let title: String
    let icon: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.blue)
            Text(title)
                .font(.headline)
            Spacer()
        }
        .padding(.horizontal)
        .padding(.top, 8)
    }
}

struct EmptyStateView: View {
    let text: String

    var body: some View {
        Text(text)
            .foregroundColor(.gray)
            .padding()
            .frame(maxWidth: .infinity)
    }
}

struct DeviceRow: View {
    let name: String
    let actionTitle: String
    let actionColor: Color
    var isDisabled: Bool = false
    let action: () -> Void

    var body: some View {
        HStack {
            Image(systemName: "bluetooth")
                .foregroundColor(.blue)

            Text(name)
                .font(.body)

            Spacer()

            Button(actionTitle) {
                action()
            }
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(actionColor)
            .cornerRadius(8)
            .disabled(isDisabled)
        }
        .padding(.vertical, 6)
    }
}
