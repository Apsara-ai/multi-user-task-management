
package com.taskmanager;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class EditTaskServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int taskId = Integer.parseInt(req.getParameter("task_id"));
        String title = req.getParameter("title");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE tasks SET title=? WHERE task_id=?"
            );

            ps.setString(1, title);
            ps.setInt(2, taskId);

            ps.executeUpdate();

            res.sendRedirect("dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}