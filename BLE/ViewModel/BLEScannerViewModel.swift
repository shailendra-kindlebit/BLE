//
//  BLEScannerViewModel.swift
//  BLE
//
//  Created by KBS on 1/19/26.
//

import Foundation
import CoreBluetooth
import SwiftUI
import Combine


class BLEScannerViewModel: ObservableObject {

    @Published var discoveredDevices: [CBPeripheral] = []
    @Published var connectedDevices: [CBPeripheral] = []

    private let scannerService = BLEScannerService()

    init() {
        scannerService.$discoveredDevices
            .assign(to: &$discoveredDevices)

        scannerService.$connectedDevices
            .assign(to: &$connectedDevices)
    }

    func startScan() {
        scannerService.startScan()
    }

    func connect(to device: CBPeripheral) {
        scannerService.connect(to: device)
    }
}
