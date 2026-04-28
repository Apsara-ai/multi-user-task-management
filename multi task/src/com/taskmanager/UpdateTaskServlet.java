package com.taskmanager;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateTaskServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            // 🔹 Get task ID
            int taskId = Integer.parseInt(req.getParameter("task_id"));

        
            String title = req.getParameter("title");
            String description = req.getParameter("description");
            String status = req.getParameter("status");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps;

            
            if (title == null) {

                ps = con.prepareStatement(
                    "UPDATE tasks SET status='Completed' WHERE task_id=?"
                );

                ps.setInt(1, taskId);

            }
    
            else {

                ps = con.prepareStatement(
                    "UPDATE tasks SET title=?, description=?, status=? WHERE task_id=?"
                );

                ps.setString(1, title);
                ps.setString(2, description);
                ps.setString(3, status);
                ps.setInt(4, taskId);
            }

            ps.executeUpdate();


            res.sendRedirect("dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}