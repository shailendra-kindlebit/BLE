//
//  BLEScannerService.swift
//  BLE
//
//  Created by KBS on 1/19/26.
//

import Foundation
import CoreBluetooth
import SwiftUI
import Combine

class BLEScannerService: NSObject, ObservableObject {

    private var centralManager: CBCentralManager!
    private var discovered: [CBPeripheral] = []
    private var connected: [CBPeripheral] = []

    @Published var discoveredDevices: [CBPeripheral] = []
    @Published var connectedDevices: [CBPeripheral] = []

    override init() {
        super.init()
        centralManager = CBCentralManager(delegate: self, queue: nil)
    }

    func startScan() {
        discovered.removeAll()
        discoveredDevices.removeAll()
        centralManager.scanForPeripherals(withServices: nil, options: nil)
    }

    func connect(to peripheral: CBPeripheral) {
        centralManager.connect(peripheral, options: nil)
    }
}

extension BLEScannerService: CBCentralManagerDelegate {

    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        if central.state != .poweredOn {
            print("Bluetooth is not enabled")
        }
    }

    func centralManager(_ central: CBCentralManager,
                        didDiscover peripheral: CBPeripheral,
                        advertisementData: [String : Any],
                        rssi RSSI: NSNumber) {

        if !discovered.contains(peripheral) {
            discovered.append(peripheral)
            discoveredDevices = discovered
        }
    }

    func centralManager(_ central: CBCentralManager,
                        didConnect peripheral: CBPeripheral) {

        if !connected.contains(peripheral) {
            connected.append(peripheral)
            connectedDevices = connected
        }
    }
}
