%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <task_name>Login</task_name>
</head>
<body>

<h2>Login</h2>
<form action="LoginServlet" method="post">

    <label>Email:</label><br>
    <input type="email" name="email" required><br><br>

    <label>Password:</label><br>
    <input type="password" name="password" required><br><br>

    <button type="Login">Login</button>

</form>
<a href="register.jsp">Register</a>
<%
    String error = request.getParameter("error");
    if("1".equals(error)) {
%>
    <p style="color:red;">Invalid email or password</p>
<%
    }
%>
</body>
</html>