# Mizani

> **Mizani** – A sleek, modern personal finance tracker built with **SwiftUI** and **SwiftData**. It helps you record incomes, expenses, and savings, view daily transactions, and see monthly summaries—all wrapped in a beautiful liquid‑style UI.

---

## 📱 Screenshots
*(Add your screenshots here – e.g. `assets/screenshot1.png`)*

![Home View](assets/screenshot-home.png)
![Add Transaction](assets/screenshot-add.png)
![Monthly Summary](assets/screenshot-summary.png)

---

## ✨ Features
- **Add transactions** with amount, details, category (Income, Savings, Expense) and optional recurrence.
- **Live daily view** showing filtered transactions for the selected month/year.
- **Monthly summary** with totals for income, expenses, and savings.
- **Liquid menu bar** – a smooth bottom navigation with a subtle fluid effect.
- **SwiftData persistence** – all data is stored locally on the device.
- **Dark‑mode ready** – UI built with light colour scheme but easy to adapt.

---

## 🛠️ Tech Stack
- **SwiftUI** – declarative UI framework for iOS/macOS.
- **SwiftData** – native data‑modeling and persistence (available from iOS 17 / macOS 14).
- **Xcode 15** – project built with the latest tools.

---

## 🚀 Getting Started
### Prerequisites
- Xcode 15 or newer.
- iOS 17+ (or macOS 14+ for Mac version).

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/mizani.git
   cd mizani
   ```
2. Open the Xcode project:
   ```bash
   open Mizani.xcodeproj
   ```
3. Build & run on a simulator or device.

### Building from the command line (optional)
```bash
xcodebuild -scheme Mizani -destination "platform=iOS Simulator,name=iPhone 15,OS=latest" clean build
```

---

## 📦 Project Structure
```
Mizani/
├─ Assets.xcassets/          # App icons & colour assets
├─ ContentView.swift        # Root view with tab navigation
├─ HomeView.swift           # List of daily transactions
├─ AddTransactionView.swift # Form to add a new transaction
├─ MonthlySummaryView.swift # Monthly aggregated view
├─ Transaction.swift        # SwiftData model
├─ LiquidMenuBar.swift      # Custom bottom navigation bar
└─ MizaniApp.swift          # App entry point
```

---

## 🤝 Contributing
Contributions are welcome! Feel free to open issues or submit pull requests.

1. Fork the repository.
2. Create a feature branch:
   ```bash
   git checkout -b feature/awesome-feature
   ```
3. Commit your changes and push:
   ```bash
   git push origin feature/awesome-feature
   ```
4. Open a Pull Request.

---

## 📜 License
This project is licensed under the **MIT License** – see the [LICENSE](LICENSE) file for details.

---

## 🔐 Security / Secrets Scan
A quick scan of the repository was performed looking for hard‑coded secrets (API keys, tokens, passwords, etc.). No secrets were found in the source code or configuration files.

---

## 🙏 Acknowledgements
- Inspired by minimalist finance apps.
- Thanks to the SwiftUI community for the beautiful UI components.
