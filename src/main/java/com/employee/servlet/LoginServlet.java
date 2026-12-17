package com.employee.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/Login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.getRequestDispatcher("index.html").forward(request, response);
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		HttpSession session= request.getSession();
		session.setAttribute("username", username);
		PrintWriter out = response.getWriter();
		if (username.equals("admin")&&password.equals("admin@123")) {
			response.sendRedirect("Dashboard");
		}
		else {
			out.println("<script type=\"text/javascript\">");
			out.println("alert('Wrong Password, Please try again.');");
			out.println("location='Login';");
			out.println("</script>");
		}
		
		
	}

}
