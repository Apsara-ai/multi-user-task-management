<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.taskmanager.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
</head>
<body>

<%
    Integer userId = (Integer) session.getAttribute("user_id");
    String role = (String) session.getAttribute("role");
    String username = (String) session.getAttribute("user");

    // 🔐 Login check
    if(userId == null){
        response.sendRedirect("login.jsp");
        return;
    }

    // 🔐 Admin check
    if(!"admin".equals(role)){
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>

<!-- ✅ Header (username + logout) -->
<div style="background:#f2f2f2;padding:10px;">
    <span>👑 Admin: <%= username %></span>

    <form action="LogoutServlet" method="get" style="float:right;">
        <button type="submit">Logout</button>
    </form>
</div>

<br>

<h1>Admin Dashboard</h1>
<h2>All tasks</h2>

<%
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement("SELECT * FROM tasks");
    ResultSet rs = ps.executeQuery();

    while(rs.next()) {
%>

<p>
    User ID: <%= rs.getInt("user_id") %> |
    <%= rs.getString("title") %> -
    <%= rs.getString("status") %>

    <a href="UpdateTaskServlet?task_id=<%= rs.getInt("task_id") %>">
        ✔ Complete
    </a>

    <a href="DeleteTaskServlet?task_id=<%= rs.getInt("task_id") %>">
        ❌ Delete
    </a>
</p>

<%
    }
%>

</body>
</html>