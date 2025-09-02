# Broadcast Log File Filter System – NDTV

## 📌 Overview
The **Broadcast Log File Filter System** was developed during my internship at **NDTV (Jul 2025, 1 month)**.  
It parses daily broadcast log files and detects key events such as **IN-BREAK** and **OUT-BREAK** hits, displaying them in a structured real-time dashboard for faster monitoring and troubleshooting.  

---

## 🔧 Prerequisites
- Visual Studio (2019 or later)  
- .NET Framework 4.7+ (for ASP.NET Web Forms)  
- Daily log files in `.txt` format (NDTV uses broadcast system logs)  

---

## 🚀 Features
- **Event Detection**  
  - Identifies and extracts `IN-BREAK` and `OUT-BREAK` events from log files.  

- **Date-Based Filtering**  
  - Search logs by specific dates with formatted lookup.  

- **Real-Time Dashboard**  
  - Displays filtered results in GridView with **Date, Time, and Event Type**.  

- **Error Handling**  
  - Alerts for invalid dates or missing files.  

---

## 🏆 Business Impact
- Automated log filtering reduced manual review time by **70%**.  
- Enabled **faster detection of broadcast interruptions**.  
- Strengthened **broadcast reliability** by ensuring operations teams had structured visibility.  

---

## 🛠 Tech Stack
- ASP.NET Web Forms (C#)  
- DataTables + GridView  
- File I/O in C#  

---

## ⚙️ Setup Instructions

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/NDTV-LogFile-Filter.git
```
### 2. Configure Log File Location
Open default.aspx.cs and update the log file path to point to your own log directory.

Example (line with FileStream):
```csharp
var filestream = new System.IO.FileStream(
    "C:\\Users\\YOURUSERNAME\\Documents\\Logs\\" + dateFF + ".txt",
    System.IO.FileMode.Open,
    System.IO.FileAccess.Read,
    System.IO.FileShare.ReadWrite);
```

👉 Replace the path with your local folder where log files are stored.
### 3. Build and Run
Open the solution in Visual Studio, build the project, and run it.

## ⚠️ Important Note
The actual NDTV broadcast log files are **confidential** and cannot be shared in this repository.  
To test this project, please use your **own sample `.txt` log files** with timestamps and event markers, and update the file path in `default.aspx.cs` accordingly.  
