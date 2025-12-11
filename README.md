# Environmental Monitoring Management System
A complete software engineering semester project developed for the course **Software Engineering** at **Ton Duc Thang University (TDTU)**.  
This system is designed to assist environmental monitoring companies in managing orders, customer data, field sampling, laboratory analysis, and returning official environmental test results.

## Project Overview
The **Environmental Monitoring Management System** (EMMS) is a Windows-based management software built using **WinForms** and **SQL Server**.  
It digitalizes the full workflow of environmental monitoring, replacing manual processes and improving accuracy, efficiency, and traceability.

The purpose of this project is to:
- Manage environmental monitoring orders  
- Track progress of field sampling & laboratory analysis  
- Input and validate environmental indicator data  
- Automatically generate official result reports (PDF)  
- Alert users when an order is near or past the deadline  
- Store customer, order, and monitoring data for long‑term tracking  

## Key Features

### 1. User Authentication
- Secure login for all staff
- Password recovery and reset
- Logout session management

### 2. Customer Management
- Add / edit / delete customer information
- Store company details, contracts, contact info
- View customer order history

### 3. Order Management
- Create monitoring orders
- Track deadlines and progress
- Manage sampling schedules
- Update real-time order status

### 4. Field Data Input & Validation
- Input environmental indicators (water, air, emissions…)
- Automatic validation for allowed ranges
- Editable values with error checking
- Store sampling history for auditing

### 5. Laboratory Analysis Management
- Track sample processing steps
- Enter analysis results
- Compare values against environmental standards
- Visualize results with graphs and clear UI

### 6. Result Report Generation
The system automatically generates:
- **PDF result reports**
- Printable official documents  
Including:
- Company info  
- Order details  
- Sampling dates  
- Analysis tables  
- Environmental indicators & limits  

### 7. Notification / Warning System
- Alerts for orders **3–4 days** before deadline
- Alerts for **late orders** + number of delayed days
- Display notification history

### 8. History & Logging
- Record all staff actions
- Track changes in orders, customers, indicators
- Ensure full traceability

## System Architecture
- **WinForms** (UI Layer)
- **Business Logic Layer**  
- **Data Layer (SQL Server)**
- ERD, Class Diagram, Sequence Diagrams included
- Stored Procedures, Triggers, Functions implemented

## Technologies Used
- C# – WinForms  
- SQL Server  
- Stored Procedures / Trigger / Function  
- PDF Generation Tools  
- UML (Usecase, Sequence, Activity, ERD)

## Team Members
| Name | Student ID |
|------|------------|
| Lý Tiểu Long | 52200168 |
| Lê Hồng Quang | 52200156 |
| Huỳnh Hoài Nam | 52200151 |
| Nguyễn Nhật Trường | 52200192 |
| Nguyễn Hoàng Ân | 52200183 |
| Đào Thụy Bảo Hân | 52200142 |

Supervisor: **ThS Võ Hoàng Quân**

## Documentation Included
The uploaded PDF contains:
- SRS (Software Requirements Specification)
- BRD (Business Requirements Document)
- Use Case + Detailed Specification
- ERD + Database design
- UML diagrams
- Static Testing & Unit Testing
- GUI Design
- Project Plan & Meeting Minutes
- Logo design document

## License
This project was created for academic purposes under TDTU guidelines.

