<%@ page import="java.sql.*" %>
<%
String url = "jdbc:mysql://localhost:3306/finedine";
String user = "root";
String password = "admin";
Connection conn = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(url, user, password);
} catch (Exception e) {
    out.println("Database Error: " + e);
}
%>