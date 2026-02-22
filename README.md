# finance_tracker

A Flutter application for tracking financial transactions with income/expense categorization and a summary overview.

---

## Getting Started

This project is a Flutter application designed to help users track their financial transactions, view summaries, and manage their personal finances efficiently.

---

## Installation

1. **Clone the repository**  
```bash
git clone https://github.com/johnkratos1/finance_tracker.git
cd finance_tracker
```

2. **Install dependencies**  
```bash
flutter pub get
```

3. **Run the app**  

For Android:
```bash
flutter run
```

For iOS:
```bash
flutter run
```

Ensure you have a simulator/emulator running, or a physical device connected.

---

## Connecting the App to the Local Backend

To use the local Node.js backend API, follow these steps:

1. **Start your Node.js API server**  
Make sure your finance backend is running:
```bash
cd finance-backend
npm run dev
```
The server should run on port `5000` by default.

---

2. **Find your PC’s IPv4 Address**  

- **Windows**:  
  Open Command Prompt and run:
  ```bash
  ipconfig
  ```
  Look for `IPv4 Address` under your active network (example: `192.168.1.10`).

- **Mac / Linux**:  
  Open Terminal and run:
  ```bash
  ifconfig
  ```
  or  
  ```bash
  ip addr show
  ```
  Find the IPv4 address of your active network interface.

---

3. **Update `api_service.dart`**  

Open `lib/services/api_service.dart` and replace the `baseUrl` with your IPv4 address:
```dart
// Example: replace with your PC's IPv4 address
static const String baseUrl = 'http://192.168.1.10:5000/api';
```

> ⚠ Make sure your mobile device or simulator is on the same network as your PC.

- **Android emulator** can use: `http://10.0.2.2:5000/api`  
- **iOS simulator** can use: `http://localhost:5000/api`  
- **Physical device** must use the actual PC IPv4 address.

---

## Features

### 1. Transactions Screen (Home)

- Displays a **list of all transactions**, sorted **newest first**.
- Each item shows:
  - `title`
  - `amount`
  - `type` (income or expense)
  - `date`
- **Summary bar** at the top showing:
  - Net balance
  - Total income
  - Total expenses
- Filter transactions by:
  - All
  - Income
  - Expense

---

### 2. Add Transaction Screen

- Form to **add a new transaction**.
- Validation on all required fields.
- On success, the app **returns to the home screen** and the new transaction is visible immediately.

---

### 3. Transaction Detail Screen

- Displays **all details** of a single transaction.
- Option to **delete** a transaction with a **confirmation prompt** to avoid accidental deletion.

---

## Resources

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)  
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)  
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)  

For help getting started with Flutter development, view the [online documentation](https://docs.flutter.dev/), which offers tutorials, samples, guidance on mobile development, and a full API reference.

