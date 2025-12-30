<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
<title>My Orders</title>
<style>
    body { font-family: 'Poppins', sans-serif; background: #f6f6f6; margin: 0; padding: 0; }
    h2 { text-align: center; margin: 30px 0; font-size: 32px; font-weight: 700; color: #333; }

    .order-wrapper { width: 90%; max-width: 1100px; margin: auto; }
    .order-card {
        display: flex; align-items: center; background: #fff;
        padding: 20px; border-radius: 18px; margin-bottom: 24px;
        box-shadow: 0 4px 16px rgba(0,0,0,0.08);
        transition: 0.3s; cursor: pointer;
    }
    .order-card:hover { transform: translateY(-4px); }

    .order-img {
        width: 165px; height: 165px;
        border-radius: 16px; object-fit: cover; margin-right: 22px;
    }

    .order-details { flex: 1; }
    .order-title { font-size: 21px; font-weight: 700; margin: 0 0 6px; color: #222; }

    .order-info { color: #555; margin: 3px 0; font-size: 15px; }
    .order-price { font-size: 21px; font-weight: 700; margin-top: 10px; color: #ff5f6d; }

    .tag {
        background: #ff5f6d; padding: 2px 10px; font-size: 13px;
        border-radius: 6px; color: #fff; margin-left: 6px;
    }

    .empty-box {
        text-align: center; font-size: 20px; color: #666;
        margin-top: 80px; line-height: 1.6;
    }
</style>
</head>
<body>

<%
String userEmail = (String) session.getAttribute("userEmail");
if (userEmail == null) {
    response.sendRedirect("index.jsp");
    return;
}

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/finedine","root","admin");

PreparedStatement ps = con.prepareStatement("SELECT * FROM orders WHERE userEmail = ? ORDER BY order_time DESC");
ps.setString(1, userEmail);
ResultSet rs = ps.executeQuery();
%>

<h2>Order History</h2>
<div class="order-wrapper">

<%
boolean hasOrders = false;
while (rs.next()) {
    hasOrders = true;
    int orderID = rs.getInt("id");

    // Fetch first product of this order to show image + name
    PreparedStatement ps2 = con.prepareStatement(
        "SELECT p.name, p.image FROM order_items oi JOIN products p ON oi.product_id = p.id WHERE oi.order_id = ? LIMIT 1"
    );
    ps2.setInt(1, orderID);
    ResultSet rs2 = ps2.executeQuery();

    String productName = "Ordered Items";
    String productImage = "default.jpg";
    if (rs2.next()) {
        productName = rs2.getString("name");
        productImage = rs2.getString("image");
    }
%>

<div class="order-card">
    <img class="order-img" src="images/<%= productImage %>" alt="Order Image">
    <div class="order-details">
        <div class="order-title"><%= productName %> <span class="tag">Order #<%= orderID %></span></div>
        <div class="order-info"><b>Payment:</b> <%= rs.getString("payment_method") %></div>
        <div class="order-info"><b>Phone:</b> <%= rs.getString("phone") %></div>
        <div class="order-info"><b>Address:</b> <%= rs.getString("address") %></div>
        <div class="order-info"><b>Date & Time:</b> <%= rs.getString("order_time") %></div>
        <div class="order-price">₹ <%= rs.getDouble("amount") %></div>
    </div>
</div>

<%
}
if (!hasOrders) {
%>

<div class="empty-box">
    🚫 You have not placed any orders yet.<br><br>
    <a href="menu.jsp" style="color:#ff5f6d; font-weight:bold; text-decoration:none;">Order Now 🍽</a>
</div>

<%
}
%>

</div>
</body>
</html>