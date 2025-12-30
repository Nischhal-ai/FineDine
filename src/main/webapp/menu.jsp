<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // USER AUTH CHECK
    String userEmail = (String) session.getAttribute("userEmail");
    String userName = (String) session.getAttribute("userName");

    if (userEmail == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    // DIRECT DATABASE CONNECTION
    Connection con = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/finedine",   // DB Name
                "root",                                   // MySQL Username
                "admin"                            // MySQL Password
        );
    } catch (Exception e) {
        out.println("Database Connection Failed: " + e.getMessage());
    }
%>

<html>
<head>
    <title>FineDine | Menu</title>
    <link rel="stylesheet" href="css/home.css">

    <style>
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: rgba(255,255,255,0.8);
            padding: 15px 50px;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        nav a {
            margin: 0 15px;
            color: #333;
            text-decoration: none;
            font-weight: 600;
        }
        nav a:hover { color: #ff5f6d; }

        .logout-btn {
            background: #ff5f6d;
            color: white;
            padding: 8px 15px;
            border-radius: 6px;
            text-decoration: none;
            margin-left: 10px;
        }

        .menu-heading {
            text-align: center;
            margin: 40px 0;
            font-size: 32px;
            font-weight: bold;
        }

        .menu-container {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 25px;
            padding: 50px;
        }

        .card {
            width: 300px;
            background: #fff;
            border-radius: 15px;
            overflow: hidden;
            text-align: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: 0.2s;
        }
        .card:hover { transform: translateY(-5px); }

        .card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .card h3 { margin: 15px 0 5px; }
        .price { color: #ff5f6d; font-weight: bold; }

        .card button {
            background: #4caf50;
            color: white;
            border: none;
            padding: 10px 20px;
            margin: 15px 0;
            border-radius: 8px;
            cursor: pointer;
        }
        .card button:hover { background: #43a047; }
    </style>
</head>

<body>
<%
    String added = request.getParameter("added");
%>

<script>
    <% if ("true".equals(added)) { %>
        alert("✔ Added to cart successfully!");
    <% } %>
</script>

<!-- HEADER -->
<header>
    <div style="font-size:24px;font-weight:700;">FineDine</div>

    <nav>
        <a href="home.jsp">Home</a>
        <a href="menu.jsp" class="active">Menu</a>
        <a href="viewCart.jsp">Cart</a>
        <a href="orders.jsp">Orders</a>
        <a href="offers.jsp">Offers</a>
    </nav>

    <div>Welcome, <b><%= userName %></b>
        <a class="logout-btn" href="logout.jsp">Logout</a>
    </div>
</header>

<h2 id="menu" class="menu-heading">Explore Our Delicious Menu</h2>

<div class="menu-container">

<%
    try {
        String query = "SELECT * FROM products";
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery(query);

        while (rs.next()) {
%>

    <!-- PRODUCT CARD -->
    <div class="card">
        <img src="images/<%= rs.getString("image") %>" alt="<%= rs.getString("name") %>">
        <h3><%= rs.getString("name") %></h3>
        <p><%= rs.getString("description") %></p>
        <span class="price">₹ <%= rs.getDouble("price") %></span>

        <form action="AddToCart.jsp" method="post">
            <input type="hidden" name="product_id" value="<%= rs.getInt("id") %>">
            <button type="submit">Add to Cart</button>
        </form>
    </div>

<%
        }
    } catch (Exception e) {
        out.println("Error fetching products: " + e.getMessage());
    }
%>

</div>

</body>
</html>