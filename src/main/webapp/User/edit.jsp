<%@page import="com.employee.dao.EmployeeDAO"%>
<%@page import="com.employee.model.Employee"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
	response.setHeader("Pragma", "no-cache");
	response.setDateHeader("Expires", 0);

	if (session == null || !"admin".equals(session.getAttribute("username"))) {
	    out.println("<script type=\"text/javascript\">");
	    out.println("alert('Please login first !!');");
	    out.println("location.href='Login';");
	    out.println("</script>");
	    return;
	}

	int id =Integer.parseInt(request.getParameter("id"));
	Employee employee=new EmployeeDAO().getEmployeeeById(id);
	if (employee == null) {
	    out.println("<script type=\"text/javascript\">");
	    out.println("alert('Employee not found !!');");
	    out.println("location.href='Dashboard';");
	    out.println("</script>");
	    return;
	}
	String currentDept = employee.getDepartment() != null ? employee.getDepartment() : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Employee</title>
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
	.nav-actions {
		display: flex;
		gap: 12px;
	}
	.back-btn {
		background-color: #475569;
		color: #fff;
		text-decoration: none;
		padding: 8px 16px;
		border-radius: 6px;
		font-size: 14px;
		font-weight: 500;
		transition: background 0.2s;
	}
	.back-btn:hover {
		background-color: #334155;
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
		max-width: 560px;
		margin: 40px auto;
		padding: 0 20px;
	}
	.form-card {
		background: #fff;
		border-radius: 8px;
		padding: 32px;
		box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.08);
	}
	.form-header {
		margin-bottom: 24px;
		border-bottom: 1px solid #e2e8f0;
		padding-bottom: 14px;
		display: flex;
		justify-content: space-between;
		align-items: center;
	}
	.form-header h2 {
		font-size: 22px;
		color: #1e293b;
		margin-bottom: 4px;
	}
	.form-header p {
		font-size: 14px;
		color: #64748b;
	}
	.id-badge {
		background-color: #fef3c7;
		color: #b45309;
		padding: 6px 12px;
		border-radius: 6px;
		font-size: 13px;
		font-weight: 700;
	}
	.form-group {
		margin-bottom: 18px;
	}
	.form-group label {
		display: block;
		font-size: 14px;
		font-weight: 600;
		color: #334155;
		margin-bottom: 6px;
	}
	.form-group input,
	.form-group select {
		width: 100%;
		padding: 10px 14px;
		border: 1px solid #cbd5e1;
		border-radius: 6px;
		font-size: 14px;
		color: #1e293b;
		background-color: #fff;
		transition: border-color 0.2s, box-shadow 0.2s;
	}
	.form-group input[readonly] {
		background-color: #f8fafc;
		color: #64748b;
		cursor: not-allowed;
	}
	.form-group input:focus,
	.form-group select:focus {
		outline: none;
		border-color: #f59e0b;
		box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.15);
	}
	.form-actions {
		display: flex;
		gap: 12px;
		margin-top: 26px;
	}
	.btn-update {
		flex: 1;
		background-color: #f59e0b;
		color: #fff;
		border: none;
		padding: 12px;
		border-radius: 6px;
		font-size: 15px;
		font-weight: 600;
		cursor: pointer;
		transition: background 0.2s;
	}
	.btn-update:hover {
		background-color: #d97706;
	}
	.btn-cancel {
		background-color: #e2e8f0;
		color: #334155;
		text-decoration: none;
		padding: 12px 20px;
		border-radius: 6px;
		font-size: 15px;
		font-weight: 500;
		text-align: center;
		transition: background 0.2s;
	}
	.btn-cancel:hover {
		background-color: #cbd5e1;
	}
</style>
</head>
<body>

	<div class="navbar">
		<h1>Employee Management System</h1>
		<div class="nav-actions">
			<a href="Dashboard" class="back-btn">Dashboard</a>
			<a href="Logout" class="logout-btn">Logout</a>
		</div>
	</div>

	<div class="container">
		<div class="form-card">
			<div class="form-header">
				<div>
					<h2>Edit Employee</h2>
					<p>Update the employee's information below.</p>
				</div>
				<span class="id-badge">ID #<%= employee.getId() %></span>
			</div>

			<form action="Edit" method="post">
				<input type="hidden" name="id" value="<%= employee.getId() %>">

				<div class="form-group">
					<label for="name">Full Name</label>
					<input type="text" id="name" name="name" value="<%= employee.getName() %>" required>
				</div>

				<div class="form-group">
					<label for="email">Email Address</label>
					<input type="email" id="email" name="email" value="<%= employee.getEmail() %>" required>
				</div>

				<div class="form-group">
					<label for="department">Department</label>
					<select id="department" name="department" required>
						<option value="Engineering" <%= "Engineering".equals(currentDept) ? "selected" : "" %>>Engineering</option>
						<option value="Human Resources" <%= "Human Resources".equals(currentDept) ? "selected" : "" %>>Human Resources</option>
						<option value="Finance" <%= "Finance".equals(currentDept) ? "selected" : "" %>>Finance</option>
						<option value="Marketing" <%= "Marketing".equals(currentDept) ? "selected" : "" %>>Marketing</option>
						<option value="Operations" <%= "Operations".equals(currentDept) ? "selected" : "" %>>Operations</option>
						<option value="Sales" <%= "Sales".equals(currentDept) ? "selected" : "" %>>Sales</option>
					</select>
				</div>

				<div class="form-group">
					<label for="designation">Designation</label>
					<input type="text" id="designation" name="designation" value="<%= employee.getDesignation() %>" required>
				</div>

				<div class="form-group">
					<label for="salary">Monthly Salary (₹)</label>
					<input type="number" id="salary" name="salary" step="0.01" min="0" value="<%= String.format("%.2f", employee.getSalary()) %>" required>
				</div>

				<div class="form-actions">
					<a href="Dashboard" class="btn-cancel">Cancel</a>
					<button type="submit" class="btn-update">Update Employee</button>
				</div>
			</form>
		</div>
	</div>

</body>
</html>
