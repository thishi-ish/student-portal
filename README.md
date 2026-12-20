# Student Attendance & Grade Portal (CS205 - OOP with Java)

A Swing desktop application with three roles (Admin, Faculty, Student).
Needs **JDK 11 or newer** (tested on 21). No external libraries.

## Run

| OS | Compile + run |
|----|----------------|
| Windows | double-click `run.bat` (or run it in a terminal) |
| Linux / macOS | `chmod +x run.sh && ./run.sh` |

Manual commands:

    javac -encoding UTF-8 -d out (all .java files under src)
    java -cp out portal.Main            # normal start
    java -cp out portal.Main --reset    # wipe saved data, reload demo data

Data is saved in `portal-data.ser` (next to where you run it).

## Demo logins

| Role | Username | Password |
|------|----------|----------|
| Admin | `admin` | `admin123` |
| Faculty | `faculty` | `faculty123` |
| Student | `1xy23cs001` (also 002, 003, 004) | `1XY23CS001` (the USN, upper case) |

Students you add later automatically get: username = USN in lower case, password = USN.

## What each role can do

* **Admin** - everything faculty can do, plus add/delete students and add subjects.
* **Faculty** - take attendance per subject, enter marks (grade appears as you type),
  view reports, export a report to .txt, see low-attendance alerts.
* **Student** - read-only: own report card (marks, grades, SGPA) and subject-wise attendance.

## Rules used

* Attendance shortage: below **75 %** in a subject (red in the tables, alert generated).
* Grades / points: O 90+ (10), A+ 80+ (9), A 70+ (8), B+ 60+ (7), B 55+ (6), C 50+ (5), P 40+ (4), F below 40 (0).
  Change them in `model/Grade.java` if your college uses a different scheme.
* SGPA = sum(credits x grade points) / sum(credits), over subjects that have marks.

## Where each syllabus topic is used

| Module | Topic | Where in the code |
|--------|-------|-------------------|
| 1 | Command-line arguments, arrays, control statements, type conversion | `Main` (`--reset`), `PortalService.seed()`, `Integer.parseInt` in the panels |
| 2 | Classes, objects, constructors, `this`, `static`, `final`, access control, nested/anonymous classes | `Student`, `Subject`, `AttendanceRecord`, `Grade`, anonymous table models in `AttendancePanel` |
| 2 | Objects as parameters, returning objects, overloading | `ReportCard(Student, List<Subject>)`, `PortalService` methods |
| 3 | Inheritance, `super`, abstract class, method overriding | abstract `Person` -> `Student`; `getRole()` |
| 3 | Interfaces: default / static / private interface methods | `report/Reportable`, implemented by `ReportCard` and `ClassSummaryReport` |
| 3 | `var` / `final` | `final` fields throughout |
| 4 | try / catch / finally-style cleanup, `throw`, `throws`, custom exceptions, chained exceptions | `exception/*`, `FileStore` (try-with-resources), `PersistenceException` wraps `IOException` |
| 4 | Threads: `Runnable`, `extends Thread`, `synchronized`, `wait/notify`, priorities-style daemon threads | `AutoSaver`, `ShortageMonitor`, `AlertBoard`, synchronized `PortalService` |
| 4 | Enumerations, autoboxing | `Grade`, `Role`, `Map<String, Integer> marks` |
| 5 | Swing: JFrame inheritance, JLabel + ImageIcon, JTextField, buttons, JTabbedPane, JScrollPane, JList, JComboBox, JTable | `ui/*` |

## Beyond the syllabus ("advanced" parts)

* Salted **PBKDF2** password hashing (`PasswordUtil`) - passwords are never stored in plain text.
* Object **serialization** with safe write (temp file then replace) - `FileStore`.
* **Generics, collections and streams** (filtering, sorting, averages) - `PortalService`, `ClassSummaryReport`.
* **Producer-consumer** threads with a background shortage monitor that can be woken instantly.
* Live table **search filter** (`TableRowSorter`) and a custom cell renderer.
* Role-based access control.

## Project layout

    src/portal/Main.java
    src/portal/model/      Person, Student, Subject, Grade, Role, AttendanceRecord, AttendanceRow, UserAccount
    src/portal/exception/  PortalException + 5 subclasses
    src/portal/service/    PortalService (logic), FileStore, PortalData
    src/portal/report/     Reportable, ReportCard, ClassSummaryReport
    src/portal/threads/    AutoSaver, ShortageMonitor, AlertBoard
    src/portal/util/       PasswordUtil, GradeCalculator
    src/portal/ui/         Login, Staff and Student windows + one panel per tab
    test/portal/           SmokeTest (24 checks, no JUnit needed), GuiSmoke (screenshots)

## Ideas for extension (good for a "mini project" demo)

change-password screen, per-date attendance history, CSV import of students, charts,
JDBC + MySQL instead of serialization, a JTree view (course -> semester -> students).
