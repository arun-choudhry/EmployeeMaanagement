package com.employee.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.employee.dao.EmployeeDAO;
import com.employee.model.Employee;

@WebServlet("/Dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession(false);
        PrintWriter out = response.getWriter();

        if (session != null && "admin".equals(session.getAttribute("username"))) {
            List<Employee> employees = new EmployeeDAO().GetAllEmployee();
            request.setAttribute("employees", employees);
            request.getRequestDispatcher("User/dashboard.jsp").forward(request, response);
        } else {
            out.println("<script type=\"text/javascript\">");
            out.println("alert('Please login first !!');");
            out.println("location='Login';");
            out.println("</script>");
        }
    }
}
