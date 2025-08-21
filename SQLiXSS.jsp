<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
<title>Vulnerable Web Application</title>
</head>
<body>
<h1>Vulnerable Web Application</h1>
 
    <form method="POST">
<label for="username">Username:</label>
<input type="text" name="username" id="username" />
<br />
<label for="password">Password:</label>
<input type="text" name="password" id="password" />
<br />
<input type="submit" value="Login" />
</form>
 
    <%
        String username = request.getParameter("username");
        String password = request.getParameter("password");
 
        // SQL Injection Vulnerability
        if (username != null && password != null) {
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb", "root", "password");
                Statement stmt = con.createStatement();
                String query = "SELECT * FROM users WHERE username = '" + username + "' AND password = '" + password + "'";
                ResultSet rs = stmt.executeQuery(query);
                if (rs.next()) {
                    out.println("Welcome, " + username + "!");
                } else {
                    out.println("Invalid credentials.");
                }
                con.close();
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        }
    %>
 
    <h2>Search</h2>
<form method="GET">
<input type="text" name="search" />
<input type="submit" value="Search" />
</form>
 
    <%
        String search = request.getParameter("search");
        if (search != null) {
            // Cross-Site Scripting (XSS) Vulnerability
            out.println("You searched for: " + search);
        }
    %>
</body>
</html>