package com.employee.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.employee.dao.EmployeeDAO;
import com.employee.model.Employee;

@WebServlet("/Edit")
public class EditServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		HttpSession session = request.getSession(false);
		PrintWriter out= response.getWriter();
		if (session == null || !"admin".equals(session.getAttribute("username"))) {
			out.println("<script type=\"text/javascript\">");
			out.println("alert('Please login first !!');");
			out.println("location='Login';");
			out.println("</script>");
			return;
		}
		else {
			request.getRequestDispatcher("User/edit.jsp").forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		PrintWriter out= response.getWriter();
		if (session == null || !"admin".equals(session.getAttribute("username"))) {
			out.println("<script type=\"text/javascript\">");
			out.println("alert('Please login first !!');");
			out.println("location='Login';");
			out.println("</script>");
			return;
		}
		else {

			int id=Integer.parseInt(request.getParameter("id"));
			String name=request.getParameter("name");
			String email=request.getParameter("email");
			String department=request.getParameter("department");
			String designation=request.getParameter("designation");
			double salary=Double.parseDouble(request.getParameter("salary"));
			boolean updated = new EmployeeDAO().updateEmployee(new Employee(id, name, email, department, designation, salary));
			if (updated) {
				out.println("<script type=\"text/javascript\">");
				out.println("alert('Employee Updated Successfully !!');");
				out.println("location='Dashboard';");
				out.println("</script>");
				return;
			} else {
				out.println("<script type=\"text/javascript\">");
				out.println("alert('Employee Updation Failed !!');");
				out.println("location='Dashboard';");
				out.println("</script>");
				return;
			}
		}
	}

}
