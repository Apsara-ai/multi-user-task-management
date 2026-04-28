<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.taskmanager.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
</head>
<body>

<%
    Integer userId = (Integer) session.getAttribute("user_id");
    String username = (String) session.getAttribute("user");

    if(userId == null){
        res.sendRedirect("login.jsp");
        return;
    }

    String search = request.getParameter("search");
    String statusFilter = request.getParameter("status");
%>

<!-- ✅ SINGLE HEADER ONLY -->
<div style="background:#f2f2f2;padding:10px;">
    <span>👋 Welcome, <%= username %></span>

    <form action="LogoutServlet" method="get" style="float:right;">
        <button>Logout</button>
    </form>
</div>

<br>

<!-- ✅ SINGLE TITLE ONLY -->
<h2>Your tasks</h2>

<!-- 🔍 SEARCH + FILTER -->
<form method="get" action="dashboard.jsp">
    <input type="text" name="search" placeholder="Search task"
           value="<%= search != null ? search : "" %>">

    <select name="status">
        <option value="">All</option>
        <option value="Pending" <%= "Pending".equals(statusFilter) ? "selected" : "" %>>Pending</option>
        <option value="Completed" <%= "Completed".equals(statusFilter) ? "selected" : "" %>>Completed</option>
    </select>

    <button type="submit">Search</button>
</form>

<br>

<!-- ➕ ADD TASK -->
 <form action="TaskServlet" method="post">

    <input name="title" placeholder="Task Name"><br><br>

    <textarea name="description" placeholder="Task Description"></textarea><br><br>

    <button>Add</button>
</form>
<br>

<%
    Connection con = DBConnection.getConnection();

    String sql = "SELECT * FROM tasks WHERE user_id=?";

    if(search != null && !search.isEmpty()){
        sql += " AND title LIKE ?";
    }

    if(statusFilter != null && !statusFilter.isEmpty()){
        sql += " AND status=?";
    }

    PreparedStatement ps = con.prepareStatement(sql);

    int i = 1;
    ps.setInt(i++, userId);

    if(search != null && !search.isEmpty()){
        ps.setString(i++, "%" + search + "%");
    }

    if(statusFilter != null && !statusFilter.isEmpty()){
        ps.setString(i++, statusFilter);
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()) {

        String st = rs.getString("status");
        String color = "black";

        if("Completed".equalsIgnoreCase(st)){
            color = "green";
        } else if("Pending".equalsIgnoreCase(st)){
            color = "red";
        }
%>

<p <b><%= rs.getString("title") %></b> -
    <%= rs.getString("status") %>

    <!-- ✔ COMPLETE BUTTON (PUT HERE) -->
    <form action="UpdateTaskServlet" method="post" style="display:inline;">
        <input type="hidden" name="task_id" value="<%= rs.getInt("task_id") %>">
        <button type="submit">✔ Complete</button>
    </form>
     
    <a href="DeleteTaskServlet?task_id=<%= rs.getInt("task_id") %>">❌ Delete</a>

    <a href="editTask.jsp?task_id=<%= rs.getInt("task_id") %>">✏️ Edit</a>
</p>

<%
    }
%>

</body>
</html>