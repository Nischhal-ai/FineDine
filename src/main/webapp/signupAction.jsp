<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*, javax.servlet.http.*" %>
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String url = "jdbc:mysql://localhost:3306/finedine";
    String user = "root";
    String dbPassword = "admin";
    Connection conn = null;
    PreparedStatement ps = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, dbPassword);
        String query = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
        ps = conn.prepareStatement(query);
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, password);
        int rows = ps.executeUpdate();
        if (rows > 0) {
            out.println("<script>alert('Signup successful! Please login now.'); window.location='index.jsp';</script>");
        } else {
            out.println("<script>alert('Signup failed. Try again.'); window.location='signup.jsp';</script>");
        }
    } catch (SQLIntegrityConstraintViolationException e) {
        out.println("<script>alert('Email already registered! Please login.'); window.location='index.jsp';</script>");
    } catch (Exception e) {
        out.println("<script>alert('Error: " + e.getMessage() + "'); window.location='signup.jsp';</script>");
    } finally {
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }
%>