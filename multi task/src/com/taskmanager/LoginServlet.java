package com.taskmanager;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=? AND password=?"
            );

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            
if (rs.next()) {

    HttpSession session = req.getSession();

    session.setAttribute("user", rs.getString("username"));
    session.setAttribute("user_id", rs.getInt("user_id"));

    String role = rs.getString("role");   // ✅ ONLY ONCE
    session.setAttribute("role", role);

    if ("admin".equals(role)) {
        res.sendRedirect("admin.jsp");
    } else {
        res.sendRedirect("dashboard.jsp");
    }

} else {
    res.sendRedirect("login.jsp?error=1");
}

        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}