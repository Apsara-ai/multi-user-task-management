package com.taskmanager;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class TaskServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            // 1. Get form data
            String title = req.getParameter("title");
            String description = req.getParameter("description");

            // 2. Get user session
            HttpSession session = req.getSession();
            int userId = (Integer) session.getAttribute("user_id");

            // 3. DB connection
            Connection con = DBConnection.getConnection();

            // 4. Insert query
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO tasks(title, description, status, user_id) VALUES (?, ?, 'Pending', ?)"
            );

            ps.setString(1, title);
            ps.setString(2, description);
            ps.setInt(3, userId);

            // 5. Execute
            ps.executeUpdate();

            // 6. Redirect back to dashboard
            res.sendRedirect("dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}