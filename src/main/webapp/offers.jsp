<%
String userName = (String) session.getAttribute("userName");
if (userName == null) response.sendRedirect("index.jsp");
%>
<html>
<head>
<title>Offers | FineDine</title>
<link rel="stylesheet" type="text/css" href="css/offers.css">

</head>
<body>

<header>
    <div style="font-size:24px;font-weight:700;">FineDine</div>
    <nav>
        <a href="home.jsp">Home</a>
        <a href="menu.jsp">Menu</a>
        <a href="viewCart.jsp">Cart</a>
        <a href="orders.jsp">Orders</a>
        <a href="offers.jsp">Offers</a>
    </nav>
    <div>Welcome, <b><%= userName %></b> <a class="logout-btn" href="logout.jsp">Logout</a></div>
</header>

<div class="offer-box">
    <h1> Exclusive Limited-Time Offer </h1>
    <h2>Get Flat 20 % Off on Orders Above Rs. 599</h2>
    <p>Offer auto-applies when you place the order.</p>
    <button onclick="location.href='menu.jsp'">Order Now</button>
</div>

<div class="offer-box">
    <h1> Festive Offer </h1>
    <h2>Get Flat 15 % Off on Orders Above Rs. 399</h2>
    <p>Offer auto-applies when you place the order.</p>
    <button onclick="location.href='menu.jsp'">Order Now</button>
</div>


<div class="offer-box">
    <h1> New Year Manaye with FineDine </h1>
    <h2>Get Flat 15 % Off on Orders Above Rs. 299</h2>
    <p>Offer auto-applies when you place the order.</p>
    <button onclick="location.href='menu.jsp'">Order Now</button>
</div>

<div class="offer-box">
    <h1> First Order Offer </h1>
    <h2>Get Flat 5 % Off on Orders Above Rs. 99</h2>
    <p>Offer auto-applies when you place the order.</p>
    <button onclick="location.href='menu.jsp'">Order Now</button>
</div>


</body>
</html>