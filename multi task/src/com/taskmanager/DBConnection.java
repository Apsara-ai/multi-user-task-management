
package com.taskmanager;

import java.sql.*;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/taskdb",
                "root",
                "4ni24is064" // put your mysql password
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}