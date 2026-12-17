<%@page import="com.employee.dao.EmployeeDAO"%>
<%@page import="com.employee.model.Employee"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	if (session == null || !"admin".equals(session.getAttribute("username"))) {
	    out.println("<script type=\"text/javascript\">");
	    out.println("alert('Please login first !!');");
	    out.println("location.href='Login';");
	    out.println("</script>");
	    return;
	}
	List<Employee> employees = new EmployeeDAO().GetAllEmployee();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Employee Management Dashboard</title>
<style>
	* {
		box-sizing: border-box;
		margin: 0;
		padding: 0;
		font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	}
	body {
		background-color: #f4f6f9;
		color: #333;
	}
	.navbar {
		background-color: #1e293b;
		color: #fff;
		padding: 16px 32px;
		display: flex;
		justify-content: space-between;
		align-items: center;
		box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
	}
	.navbar h1 {
		font-size: 20px;
		font-weight: 600;
	}
	.logout-btn {
		background-color: #ef4444;
		color: #fff;
		text-decoration: none;
		padding: 8px 16px;
		border-radius: 6px;
		font-size: 14px;
		font-weight: 500;
		transition: background 0.2s;
	}
	.logout-btn:hover {
		background-color: #dc2626;
	}
	.container {
		max-width: 1150px;
		margin: 32px auto;
		padding: 0 20px;
	}
	.header-bar {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 20px;
	}
	.header-bar h2 {
		font-size: 22px;
		color: #1e293b;
	}
	.add-btn {
		background-color: #2563eb;
		color: #fff;
		text-decoration: none;
		padding: 10px 18px;
		border-radius: 6px;
		font-size: 14px;
		font-weight: 500;
		transition: background 0.2s;
	}
	.add-btn:hover {
		background-color: #1d4ed8;
	}
	.table-card {
		background: #fff;
		border-radius: 8px;
		box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.08);
		overflow-x: auto;
	}
	table {
		width: 100%;
		border-collapse: collapse;
		text-align: left;
	}
	thead {
		background-color: #f8fafc;
		border-bottom: 2px solid #e2e8f0;
	}
	th {
		padding: 14px 16px;
		font-size: 13px;
		font-weight: 600;
		text-transform: uppercase;
		color: #475569;
		letter-spacing: 0.5px;
	}
	td {
		padding: 14px 16px;
		font-size: 14px;
		border-bottom: 1px solid #e2e8f0;
		color: #334155;
	}
	tbody tr:hover {
		background-color: #f8fafc;
	}
	.badge {
		background-color: #e0f2fe;
		color: #0369a1;
		padding: 4px 10px;
		border-radius: 12px;
		font-size: 12px;
		font-weight: 600;
	}
	.actions {
		display: flex;
		gap: 8px;
	}
	.btn-edit, .btn-delete {
		border: none;
		cursor: pointer;
		padding: 6px 12px;
		border-radius: 4px;
		font-size: 13px;
		font-weight: 500;
		transition: opacity 0.2s;
	}

	.btn-edit {
		background-color: #f59e0b;
		color: #fff;
	}
	.btn-delete {
		background-color: #ef4444;
		color: #fff;
	}
	.btn-edit:hover, .btn-delete:hover {
		opacity: 0.85;
	}
	.empty-state {
		text-align: center;
		padding: 32px;
		color: #64748b;
	}
</style>
</head>
<body>

	<div class="navbar">
		<h1>Employee Management System</h1>
		<a href="Logout" class="logout-btn">Logout</a>
	</div>

	<div class="container">
		<div class="header-bar">
			<h2>Employee Directory</h2>
			<a href="Register" class="add-btn">+ Register New Employee</a>
		</div>

		<div class="table-card">
			<table>
				<thead>
					<tr>
						<th>Employee ID</th>
						<th>Employee Name</th>
						<th>Employee Email</th>
						<th>Department</th>
						<th>Designation</th>
						<th>Salary</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
				<%
					if (employees != null && !employees.isEmpty()) {
						for (Employee employee : employees) {
				%>
					<tr>
						<td>#<%= employee.getId() %></td>
						<td><strong><%= employee.getName() %></strong></td>
						<td><%= employee.getEmail() %></td>
						<td><span class="badge"><%= employee.getDepartment() %></span></td>
						<td><%= employee.getDesignation() %></td>
						<td>&#8377;<%= String.format("%,.2f", employee.getSalary()) %></td>
						<td class="actions">
							<form action="Edit" method="post" style="margin: 0;">
								<input type="hidden" name="id" value="<%= employee.getId() %>">
								<button type="submit" class="btn-edit">Edit</button>
							</form>
						
							<form action="Delete" method="post" style="margin: 0;" onsubmit="return confirm('Are you sure you want to delete this employee?');">
								<input type="hidden" name="id" value="<%= employee.getId() %>">
								<button type="submit" class="btn-delete">Delete</button>
							</form>
						</td>

					</tr>
				<%
						}
					} else {
				%>
					<tr>
						<td colspan="7" class="empty-state">No employee records found.</td>
					</tr>
				<%
					}
				%>
				</tbody>
			</table>
		</div>
	</div>

</body>
</html>
