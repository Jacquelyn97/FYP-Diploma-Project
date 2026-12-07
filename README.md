# SafeWisdom: a Windows Cyber Security Tool (Diploma FYP)

A Windows desktop app in C# (.NET Framework 4.8, WinForms) that I built as my Final Year Project for the Diploma in Information Technology Infrastructure Cyber Security at the New Era Institute of Vocational and Continuing Education (NEIVCE), Malaysia.

It pairs short educational content about network security with small tools the user can try, so computer security is something to experience and not only read about.

## Features

| Feature | What it does |
| --- | --- |
| **Accounts** | Registration and login backed by a MySQL database (queries use parameters). |
| **Performance** | A live monitor of CPU, RAM and disk usage with progress bars and a chart, using Windows performance counters. |
| **File scan: Simple** | Computes the MD5 hash of a chosen file, for checking file integrity. |
| **File scan: Advanced** | Opens the VirusTotal upload page inside the app (Microsoft WebView2). |
| **Free VPN** | Builds a Windows VPN connection (phonebook file and `rasdial` script) from the host, username and password the user enters. |
| **Knowledge, Help, Contact** | In-app pages with cyber security background and support information. |
| **Update, Logout** | The Update page launches a separate `updater.exe` (not part of this repo); Logout ends the session. |

## Screenshots

| Sign in | Create account |
| --- | --- |
| ![Sign in](docs/screenshots/sign-in.png) | ![Create account](docs/screenshots/create-account.png) |

| Knowledge page | Performance monitor |
| --- | --- |
| ![Knowledge page](docs/screenshots/knowledge.png) | ![Performance monitor](docs/screenshots/performance.png) |

| Simple scan (MD5) | Advanced scan (VirusTotal) |
| --- | --- |
| ![MD5 scanner](docs/screenshots/md5-scanner.png) | ![VirusTotal in the app](docs/screenshots/virustotal.png) |

## Tech stack

C# · .NET Framework 4.8 · Windows Forms · Krypton Toolkit (ComponentFactory) · MetroModernUI · MySQL (`MySql.Data`) · Microsoft Edge WebView2

## Project structure

```
Final.sln             Visual Studio solution
Final/                application source (entry point: Program.cs, starts Form1)
sql/schema.sql        minimal MySQL schema for the user table
docs/
  blueprint.pdf / .pptx            design blueprint
  final-project-presentation.pdf   final presentation slides
  gantt-chart.xlsx                 project plan
  flow-charts/                     flow charts for sign up, sign in, scan, VPN, performance, update and logout
  screenshots/                     app screenshots used in this README
```

## Getting started

You need Windows, Visual Studio and a local MySQL server.

1. Open `Final.sln` in Visual Studio. NuGet packages (MySql.Data, MetroModernUI, WebView2) restore on build.
2. **Krypton Toolkit:** the project references the Krypton DLLs at `..\..\Krypton-master\Bin\` (outside this repo). Download the Krypton Toolkit, put the DLLs at that path, or point the `ComponentFactory.Krypton.*` references in `Final.csproj` to your own copy.
3. Run `sql/schema.sql` in MySQL to create the `myweb` database and the `user` table.
4. Set your own MySQL password in the connection string in `Final/SQL_Database.cs`.
5. Build and run.

## Notes

- The Free VPN page displays a test login for the free vpnbook.com service and notes on screen that the password changes. It links to vpnbook.com for the current one.
- The full FYP report is not in this repo.
