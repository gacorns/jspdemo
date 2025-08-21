<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%
    String userInput = request.getParameter("input");
    String sqlQuery = "SELECT * FROM users WHERE username = '" + userInput + "'";
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
 
    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "user", "password");
        stmt = conn.createStatement();
        rs = stmt.executeQuery(sqlQuery);
        while (rs.next()) {
            out.println("User: " + rs.getString("username"));
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>
 
<form method="GET" action="">
<input type="text" name="input" />
<input type="submit" value="Submit" />
</form>
 
<%
    String xssInput = request.getParameter("xssInput");
    out.println("XSS Output: " + xssInput);
%>
 
<form method="GET" action="">
<input type="text" name="xssInput" />
<input type="submit" value="Submit" />
</form>