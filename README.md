# 🚆 Railway Reservation System

A web-based Railway Reservation System developed using **Python, Flask, MySQL, HTML, CSS, and JavaScript**. The application allows users to explore trains and routes, view train details, and book tickets through a simple and user-friendly interface.

The project aims to simplify railway reservation operations while demonstrating the integration of a relational database with a web application.

##  Features

- **Home Page:** Simple and user-friendly interface.
- **Train Search:** View available trains and their details.
- **Route Exploration:** Explore train routes and destinations.
- **Ticket Booking:** Book train tickets through the application.
- **Database Management:** Store and retrieve railway information using MySQL.
- **Admin Panel:** Manage railway information.

##  Technologies Used

| Component | Technology |
|---|---|
| Frontend | HTML, CSS, JavaScript |
| Backend | Python, Flask |
| Database | MySQL |
| Development Tools | VS Code, MySQL Workbench |

##  Project Structure

```text
Railway-Reservation-System/
│
├── app.py                 # Flask application and backend routes
├── db.py                  # Database connection handling
├── templates/             # HTML templates
├── static/                # CSS, JavaScript and images
├── requirements.txt       # Python dependencies
└── README.md              # Project documentation
```

*Note: The project structure above represents the main files and directories.*

##  Installation and Setup

Follow these steps to run the project locally.

### 1. Prerequisites

Make sure the following software is installed:

- Python
- MySQL Server
- MySQL Workbench (recommended)
- Git (optional, for cloning the repository)

### 2. Clone the Repository

Open your terminal and execute:

```bash
git clone <repository-url>
```

Navigate to the project directory:

```bash
cd Railway-Reservation-System
```

Alternatively, download the repository as a ZIP file and extract it.

### 3. Install Dependencies

Open the project folder in VS Code and run:

```bash
pip install -r requirements.txt
```

### 4. Configure the Database

1. Open MySQL Workbench.
2. Create the required database.
3. Create the necessary tables and execute the SQL queries provided with the project.
4. Configure the database connection using your own MySQL credentials in the appropriate configuration file.

Make sure the database server is running before starting the application.

**Important:** Do not upload database passwords or other sensitive credentials to GitHub.

### 5. Run the Application

Execute the following command in the terminal:

```bash
python app.py
```

Once the Flask server starts, open your browser and visit:

```text
http://127.0.0.1:5000/
```

The application should now be accessible locally.

##  Future Improvements

The project can be extended with additional functionalities, including:

- User registration and login authentication.
- Enhanced seat availability management.
- Ticket cancellation functionality.
- Online payment integration.

##  Project Purpose

The primary objective of this project is to apply **Relational Database Management System (RDBMS)** concepts to a real-world railway reservation scenario.

It focuses on:

- Designing and managing relational database tables.
- Establishing relationships between different entities.
- Using SQL queries to retrieve, insert, and manipulate data.
- Implementing database connectivity with a web application.
- Understanding the interaction between frontend, backend, and database components.

Through this project, we gained practical experience in integrating Python, Flask, and MySQL to develop a functional web application.

---

**Developed as an academic project to explore database management and web application development.**
