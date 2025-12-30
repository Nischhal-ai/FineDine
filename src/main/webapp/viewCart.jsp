<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    HashMap<Integer, Integer> cart = (HashMap<Integer, Integer>) session.getAttribute("cart");
%>

<!-- HEADER START -->
<html>
<head>
<title>Your Cart</title>
<style>
    body { font-family: 'Poppins', sans-serif; background: #f5f5f5; margin:0; padding:0; }

    /* HEADER BAR */
    .navbar {
        width: 100%;
        background: #ff5f6d;
        padding: 14px 0;
        text-align: center;
        position: sticky;
        top: 0;
        z-index: 1000;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }
    .navbar a {
        color: white;
        font-size: 18px;
        text-decoration: none;
        margin: 0 22px;
        font-weight: 600;
    }
    .navbar a:hover {
        text-decoration: underline;
    }
</style>
</head>

<body>

<div class="navbar">
    <a href="home.jsp">Home</a>
    <a href="menu.jsp">Menu</a>
    <a href="viewCart.jsp">View Cart</a>
    <a href="orders.jsp">My Orders</a>
    <a href="logout.jsp">Logout</a>
</div>
<!-- HEADER END -->


<%
    // EMPTY CART PAGE
    if (cart == null || cart.isEmpty()) {
%>

<div style="padding-top:120px; text-align:center;">
    <div style="background:white; width:420px; margin:auto; padding:35px; border-radius:18px;
                box-shadow:0 4px 20px rgba(0,0,0,0.12);">
        <div style="font-size:26px; font-weight:700; margin-bottom:10px;">🛒 Your Cart is Empty</div>
        <p style="color:#666; font-size:15px; margin-bottom:18px;">Add delicious food to your cart!</p>
        <a href="menu.jsp" style="background:#ff5f6d; color:white; padding:12px 28px;
                                  border-radius:10px; font-size:18px; text-decoration:none;">
            Explore Menu 🍽
        </a>
    </div>
</div>

</body>
</html>

<%
        return;
    }

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/finedine", "root", "admin");

    double total = 0.0;
%>

<h2 style="text-align:center;margin-top:40px;font-size:32px;">Your Shopping Cart</h2>

<table style="width:80%;margin:auto;margin-top:40px;background:white;border-radius:14px;
               overflow:hidden;box-shadow:0 4px 20px rgba(0,0,0,0.1);">
    <tr>
        <th style="background:#ff5f6d;color:white;padding:14px;font-size:18px;">Item</th>
        <th style="background:#ff5f6d;color:white;padding:14px;font-size:18px;">Price (₹)</th>
        <th style="background:#ff5f6d;color:white;padding:14px;font-size:18px;">Quantity</th>
        <th style="background:#ff5f6d;color:white;padding:14px;font-size:18px;">Subtotal (₹)</th>
    </tr>

<%
    for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
        int pid = entry.getKey();
        int qty = entry.getValue();

        PreparedStatement ps = con.prepareStatement("SELECT name, price FROM products WHERE id=?");
        ps.setInt(1, pid);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            double price = rs.getDouble("price");
            double subtotal = price * qty;
            total += subtotal;
%>

    <tr>
        <td style="padding:14px;border-bottom:1px solid #ddd;"><%= rs.getString("name") %></td>
        <td style="padding:14px;border-bottom:1px solid #ddd;">₹ <%= price %></td>
        <td style="padding:14px;border-bottom:1px solid #ddd;"><%= qty %></td>
        <td style="padding:14px;border-bottom:1px solid #ddd;">₹ <%= subtotal %></td>
    </tr>

<%
        }
    }
%>

</table>

<div style="text-align:center; margin: 25px; font-size: 24px; font-weight: 700;">
    Total Amount: ₹ <%= total %>
</div>

<div style="text-align:center; margin-bottom:40px;">
    <a href="payment.jsp?amount=<%= total %>"
       style="background:#ff5f6d;color:white;padding:14px 32px;border-radius:10px;
              text-decoration:none;font-size:18px;">
        Proceed to Payment
    </a>
</div>

</body>
</html>