
# 📡 Multiple BLE Scanner (SwiftUI + MVVM)

A modern **Bluetooth Low Energy (BLE) scanner for iOS** built using:

- **SwiftUI**
- **CoreBluetooth**
- **MVVM Architecture**
- **Combine (Published properties)**
- Clean, reusable components
- Production-ready structure

This project demonstrates how to scan, list, and connect to multiple BLE devices with a clean UI and scalable architecture.

---

## 🚀 Features

✅ Scan for nearby BLE devices  
✅ Display discovered devices in a clean list  
✅ Connect to selected devices  
✅ Show connected devices separately  
✅ Empty states for better UX  
✅ Reusable SwiftUI components  
✅ MVVM architecture  
✅ Easily extendable for real products  

---

## 🧱 Architecture (MVVM)

The project follows a clear separation of concerns:

ContentView (View)
↓
BLEScannerViewModel (ViewModel)
↓
BLEScannerService (Bluetooth Service Layer)

yaml
Copy code

### Responsibilities:

| Layer | Purpose |
|------|---------|
| **View (ContentView)** | UI only — no business logic |
| **ViewModel** | Exposes data to UI and handles actions |
| **Service** | Handles CoreBluetooth logic |

---

## 📁 Project Structure

📂 BLE Scanner
├── ContentView.swift
├── BLEScannerViewModel.swift
├── BLEScannerService.swift
└── Components
├── SectionHeader.swift
├── EmptyStateView.swift
└── DeviceRow.swift

yaml
Copy code

---

## 🔧 Requirements

- iOS **15.0+**
- Xcode **14+**
- Swift **5.7+**
- Physical iPhone / iPad (BLE does NOT work in Simulator)

---

## ⚙️ Required Permissions (IMPORTANT)

Add this to your **Info.plist**:

<key>NSBluetoothAlwaysUsageDescription</key>
<string>This app needs Bluetooth access to scan nearby devices.</string>

<key>NSBluetoothPeripheralUsageDescription</key>
<string>This app connects to nearby BLE devices.</string>
▶️ How to Run
Clone the repo:

bash
Copy code
git clone https://github.com/YOUR_USERNAME/multiple-ble-scanner.git
Open in Xcode:

bash
Copy code
open MultipleBLEScanner.xcodeproj
Run on a real device

Tap Start Scanning

Tap Connect to any device

📸 UI Preview (Concept)
Gradient Start Scan button

Section headers with icons

List of discovered devices

Separate list for connected devices

Clean, modern SwiftUI look

(You can add screenshots here later)

🛠 Future Enhancements (Roadmap)
 Show RSSI signal strength

 Show device battery level

 Auto-connect to known devices

 Save devices in CoreData

 Detailed device info screen

 Device renaming

 Background scanning

 BLE characteristic read/write

👨‍💻 Author
iOS & Flutter Developer
8+ years of mobile development experience

🤝 Contributions
Contributions are welcome!

Fork the repo

Create a new branch

Submit a PR

📜 License
MIT License — free to use, modify, and distribute.

⭐ If you like this project
Please star ⭐ this repository and follow for more iOS examples!
