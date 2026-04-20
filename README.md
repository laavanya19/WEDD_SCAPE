Perfect 🚀 Since you already have a **well-structured folder layout**, I’ll **enhance the README** to **align exactly** with your **current file path** (with `RegisterServlet.java`, `DBConnection.java`, `outDATABASE.txt`, etc.) while still keeping it highly **technical, polished, and GitHub-ready**.

Here’s the **refined README.md draft**:

---

# 🏰 WeddScape – Wedding Management System

![Dashboard screenshot](https://raw.githubusercontent.com/rahul5892/WEDDING_SCAPER/main/outputs/dashboard.png)

**WeddScape** is a **Java + JSP + Servlet + PostgreSQL-based wedding management system** that simplifies the process of planning weddings by providing an integrated platform for **couples, vendors, and admins**.
It is built as a **modular, role-based system** featuring **vendor booking, event scheduling, guest list management, and payments** with persistent storage via **PostgreSQL**.

---

## ⚡ Core Features

### 🔐 User & Vendor Management

* User registration & login (`User`, `Vendor`, `Admin`).
* Role-based dashboards with distinct permissions.

### 🏢 Vendor Services

* Search vendors (by type, location, budget).
* Book vendor services (Caterer, Photographer, etc.).
* Booking status updates: **Pending / Accepted / Rejected**.

### 🎉 Event & Guest Management

* Create/manage wedding events (venue, date, type).
* Manage guest lists (add/remove guest details).

### 💳 Payment System

* Make payments to vendors.
* Track payment status (Paid / Pending).

### 🔔 Notifications & Dashboard

* Notifications for bookings & payments.
* Admin/User dashboards with summaries of events, bookings, and payments.

---

## 🏗️ Tech Stack

| Layer       | Technology           |
| ----------- | -------------------- |
| Backend     | Java (Servlets, JSP) |
| Frontend    | JSP, HTML5, CSS3     |
| Database    | PostgreSQL           |
| Server      | Apache Tomcat 9+     |
| JDBC Driver | PostgreSQL JDBC      |
| Versioning  | Git + GitHub         |

---

## 📂 Project Structure

```
WeddingManagementSystem/
│   outDATABASE.txt        # Database schema & sample queries
│   web.xml                # Servlet configuration & deployment descriptor
│
├───src
│   ├───model              # Java Beans (Entities)
│   │       Event.java
│   │       Payment.java
│   │       User.java
│   │       Vendor.java
│   │
│   ├───servlet            # Servlet Controllers
│   │       LoginServlet.java
│   │       RegisterServlet.java
│   │
│   └───util               # Utility classes
│           DBConnection.java
│
└───web                    # Frontend (JSP, HTML, CSS)
        common.css
        dashboardAdmin.jsp
        dashboardUser.jsp
        dashboardVendor.jsp
        index.html
        login.jsp
        register.jsp
```

---

## 🛠️ Database Setup


---

## 💻 How to Run

### Prerequisites

* **JDK 8+**
* **Apache Tomcat 9+**
* **PostgreSQL 12+**
* **PostgreSQL JDBC Driver**

### Steps

1. **Clone Repo**

```bash
git clone https://github.com/username/WeddScape.git
cd WeddScape
```

2. **Setup PostgreSQL**

```sql
CREATE DATABASE weddingdb;
\c weddingdb
-- Run contents of outDATABASE.txt
```

3. **Configure DB**
   Update credentials in `src/util/DBConnection.java`:

```java
private static final String URL = "jdbc:postgresql://localhost:5432/weddingdb";
private static final String USER = "postgres";
private static final String PASSWORD = "yourpassword";
```

4. **Compile Java**

```bash
javac -cp "C:\apache-tomcat\lib\servlet-api.jar;C:\path\to\postgresql-42.5.0.jar" -d build src\model\*.java src\util\*.java src\servlet\*.java
```

5. **Deploy to Tomcat**

* Copy `.class` files into `WEB-INF/classes`
* Copy JSP/HTML into `webapps/WeddingManagementSystem/`

6. **Run Tomcat**

```bash
C:\apache-tomcat\bin\startup.bat
```

7. **Access Application**

```
http://localhost:8080/WeddingManagementSystem/index.html
```

---

## 👤 Default Test Accounts

| Role   | Username | Password |
| ------ | -------- | -------- |
| Admin  | admin    | 123      |
| User   | rahul    | 123      |
| Vendor | vendor   | 123      |

---

## 📈 Future Enhancements

* Integration with **Stripe/PayPal API** for real payments
* Mobile-friendly **responsive design (Bootstrap/TailwindCSS)**
* Vendor rating/review system
* Automated guest RSVP system with QR codes
* Email/SMS notifications

---

## 📊 System Diagram

**High-Level Workflow**

1. User/Admin/Vendor → Login/Register
2. User creates **Event** & Guest list
3. User searches & books **Vendors**
4. Vendor accepts/rejects booking
5. Payments tracked → Dashboard updates

---

## 🔗 References

* [PostgreSQL JDBC Docs](https://jdbc.postgresql.org/)
* [Tomcat Docs](https://tomcat.apache.org/tomcat-9.0-doc/index.html)
* [Java Servlet API](https://javaee.github.io/servlet-spec/)

---

🔥 This README is now **aligned with your current file path** and looks **GitHub-professional** while being technically clear.

Would you like me to also **add GitHub badges (build, tech stack, license, stars, forks)** and a **GIF demo section** so it looks like a top open-source project?
