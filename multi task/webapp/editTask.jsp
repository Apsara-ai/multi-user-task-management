<%@ page import="java.sql.*" %>
<%@ page import="com.taskmanager.DBConnection" %>

<%
int taskId = Integer.parseInt(request.getParameter("task_id"));

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM tasks WHERE task_id=?"
);

ps.setInt(1, taskId);

ResultSet rs = ps.executeQuery();

rs.next();
%>

<h2>Edit Task</h2>

<form action="UpdateTaskServlet" method="post">

    <input type="hidden" name="task_id" value="<%= taskId %>">

    <input type="text" name="title" value="<%= rs.getString("title") %>"><br><br>

    <textarea name="description"><%= rs.getString("description") %></textarea><br><br>

    <select name="status">
        <option>Pending</option>
        <option>Completed</option>
    </select><br><br>

    <button type="submit">Update Task</button>

</form>