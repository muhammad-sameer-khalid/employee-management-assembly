# Employee Management System – x86 Assembly

A console-based Employee Management System developed using **x86 Assembly Language**, MASM, and the Irvine32 library.

The project demonstrates how low-level programming concepts can be applied to build a structured application with employee record management, password authentication, and interactive user input/output.

## Overview

The system provides a simple interface for managing employee records through a set of predefined operations.

Each employee is represented by a record containing:

- Employee ID
- Employee Name
- Age
- Department

The application uses structured memory storage and manually implemented data manipulation routines to manage employee information without relying on high-level programming abstractions.

A password authentication mechanism is also implemented to restrict access to the system.

## Features

- **Password Authentication:** Restricts access to the application through password verification.
- **Add Employee:** Create new employee records.
- **View Employees:** Display stored employee information.
- **Search Employee:** Find an employee using their unique ID.
- **Delete Employee:** Remove employee records from storage.
- **Unique ID Verification:** Prevent duplicate employee IDs.
- **Record Management:** Maintain employee records within predefined array capacities.
- **Data Manipulation:** Implement low-level string copying, comparison, and record handling.
- **Interactive Console Interface:** Menu-driven interaction through text-based input and output.

## Technical Implementation

### 1. Employee Record Storage

Employee information is stored in structured memory locations using predefined array capacities.

Each record maintains the employee's ID, name, age, and department.

### 2. Password Authentication

The application begins with a password verification mechanism. Users must provide the correct password before accessing the employee management functionality.

### 3. Employee Operations

The system implements the following operations:

| Operation | Description |
|---|---|
| Add | Stores a new employee record. |
| View | Displays all stored employee records. |
| Search | Locates an employee using their ID. |
| Delete | Removes an employee record from storage. |

### 4. Low-Level Data Manipulation

The project implements data handling directly at the assembly level, including:

- String copying and comparison.
- Memory manipulation.
- Employee ID comparison and uniqueness verification.
- Record deletion through data shifting.
- Loop-based array traversal.
- Procedure-based program organization.

### 5. Control Flow and Procedures

The application uses loops, conditional branching, and procedure calls to organize its functionality and handle different user operations.

## Technologies & Tools

| Technology | Purpose |
|---|---|
| x86 Assembly Language | Core application implementation |
| MASM | Microsoft Macro Assembler |
| Irvine32 Library | Console input/output and assembly support |
| Windows | Target operating system |
| 32-bit Console Environment | Application execution |

## Learning Objectives

This project demonstrates practical understanding of:

- x86 Assembly Language programming.
- Registers and memory manipulation.
- Arrays and structured data storage.
- Loops and conditional branching.
- Procedure calls and modular programming.
- String manipulation at the assembly level.
- User input/output handling.
- Basic authentication and data validation.
- Record insertion, searching, and deletion.

## Building & Running

The project is designed for a **32-bit Windows environment** using MASM and the Irvine32 library.

To build and run it:

1. Set up MASM with the Irvine32 library.
2. Configure the required include and library paths.
3. Open the assembly source in a compatible development environment.
4. Assemble and link the program with the Irvine32 library.
5. Run the resulting 32-bit console application.

**Note:** The Irvine32 library and its dependencies must be properly configured before compilation.

## Project Information

| Detail | Information |
|---|---|
| Project | Employee Management System |
| Language | x86 Assembly |
| Assembler | MASM |
| Library | Irvine32 |
| Platform | Windows |
| Architecture | 32-bit |
| Application Type | Console Application |
| Project Category | Academic / Low-Level Programming |

## License

No license has been specified. Verify the original project ownership and Irvine32 library licensing before selecting a distribution license.