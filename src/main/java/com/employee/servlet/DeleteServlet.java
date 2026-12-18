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


@WebServlet("/Delete")
public class DeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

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
			int id = Integer.parseInt(request.getParameter("id"));
			boolean deleted = new EmployeeDAO().deleteEmployee(id);
			if (deleted) {
				out.println("<script type=\"text/javascript\">");
				out.println("alert('Employee Deleted Successfully !!');");
				out.println("location='Dashboard';");
				out.println("</script>");
			} else {
				out.println("<script type=\"text/javascript\">");
				out.println("alert('Employee Deletion Failed !!');");
				out.println("location='Dashboard';");
				out.println("</script>");
			}
		}
	}

}
