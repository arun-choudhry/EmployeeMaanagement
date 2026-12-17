# Employee Management System

A Java web application for managing employee records through a servlet-based administration portal. It uses Hibernate for MySQL persistence and JSP/HTML for the user interface.

## Features

- Administrator login
- Employee registration
- Employee directory/dashboard
- MySQL persistence through Hibernate
- Maven WAR packaging

## Technology Stack

- Java 17
- Java Servlets and JSP
- Hibernate 5.6
- MySQL 8
- Apache Tomcat 9
- Maven

## Project Structure

```text
src/
├── main/
│   ├── java/com/employee/
│   │   ├── dao/       # Hibernate data access
│   │   ├── model/     # Employee entity
│   │   └── servlet/   # Login, dashboard, and registration servlets
│   ├── resources/     # Hibernate configuration
│   └── webapp/        # HTML, JSP, and web application configuration
└── test/              # JUnit tests
```

## Prerequisites

- JDK 17 or later
- Apache Maven
- MySQL 8 or later
- Apache Tomcat 9

## Database Configuration

The default Hibernate configuration expects a local MySQL server:

- URL: `jdbc:mysql://localhost:3306/employee_db`
- Username: `root`
- Password: empty

The database is created automatically when it does not exist, and Hibernate's `hbm2ddl.auto` setting is configured to update the schema.

Update [hibernate.cfg.xml](src/main/resources/hibernate.cfg.xml) if your MySQL credentials or connection details differ:

```xml
<property name="hibernate.connection.url">jdbc:mysql://localhost:3306/employee_db?createDatabaseIfNotExist=true&amp;useSSL=false&amp;serverTimezone=UTC</property>
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password">YOUR_PASSWORD</property>
```

> Avoid committing real database passwords. Consider using environment-specific configuration or an external secret manager for production use.

## Running the Application

1. Create/start MySQL and ensure the configured user can create the `employee_db` database.
2. Build the WAR:

   ```bash
   mvn clean package
   ```

3. Deploy `target/EmployeeMaanagement-0.0.1-SNAPSHOT.war` to Tomcat 9, or import the project into Spring Tools for Eclipse and run it on a Tomcat server.
4. Open the application at:

   ```text
   http://localhost:8080/EmployeeMaanagement/
   ```

The deployed context path may differ depending on the WAR name or Tomcat configuration.

## Login

The current demo login is implemented with fixed credentials:

- Username: `admin`
- Password: `admin@123`

These credentials are intended for development/demonstration only. Replace the hard-coded authentication with a secure authentication and password-storage implementation before production use.

## Testing

Run the Maven test suite:

```bash
mvn test
```

## Security Notice

This project is a learning/demo application and should not be deployed unchanged to production. Authentication is currently hard-coded, database credentials are stored in configuration, and additional authorization, input validation, and HTTPS protections are needed for a production environment.

## Contributing

Contributions, bug reports, and feature requests are welcome. Please open an issue or submit a pull request with a clear description of the change.

## License

No license has been specified for this project. A license should be added before others are granted rights to use, copy, modify, or distribute the code.
