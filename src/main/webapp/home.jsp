<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Restrict access to logged-in users only
    String userEmail = (String) session.getAttribute("userEmail");
    String userName = (String) session.getAttribute("userName");
    if (userEmail == null) {
        response.sendRedirect("index.jsp");
    }
%>
<html>
<head>
    <title>FineDine | Home</title>
    <link rel="stylesheet" href="css/home.css">
    <style>
        html { scroll-behavior: smooth; }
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
        .logo { font-size: 24px; font-weight: bold; }
        nav a { margin: 0 15px; color: #333; text-decoration: none; font-weight: 600; }
        nav a:hover { color: #ff5f6d; }
        .user-info { font-size: 14px; color: #333; }
        .logout-btn { background: #ff5f6d; color: white; padding: 8px 15px; border-radius: 6px; text-decoration: none; margin-left: 10px; }
       .hero {
           height: 100vh;
           position: relative;
           display: flex;
           flex-direction: column;
           justify-content: center;
           align-items: center;
           text-align: center;
           color: white;
           overflow: hidden;
       }

       /* Background Image with Overlay */
       .hero::before {
           content: "";
           position: absolute;
           top: 0;
           left: 0;
           width: 100%;
           height: 100%;
           background:
               linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)),
               url("images/bg1.jpeg") center/cover no-repeat;
           z-index: -1;   /* behind text */
           filter: brightness(0.85);
       }

       .hero h1 {
           font-size: 60px;
           margin: 0;
       }

       .hero p {
           font-size: 22px;
           margin-top: 15px;
       }

        .hero h1 { font-size: 60px; margin: 0; }
        .hero p { font-size: 22px; margin-top: 15px; }
        .scroll-btn { margin-top: 30px; background: #ff5722; color: #fff; border: none; padding: 12px 30px; font-size: 18px; border-radius: 8px; cursor: pointer; }
        .scroll-btn:hover { background: #e64a19; }
        .menu-container { display: flex; justify-content: center; flex-wrap: wrap; gap: 25px; padding: 50px; }
        .card { background: #fff; border-radius: 15px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); width: 300px; overflow: hidden; text-align: center; transition: transform 0.2s; }
        .card:hover { transform: translateY(-5px); }
        .card img { width: 100%; height: 200px; object-fit: cover; }
        .card h3 { margin: 15px 0 5px; }
        .card p { padding: 0 15px; color: #555; font-size: 14px; }
        .card span { display: block; margin: 10px 0; font-weight: bold; color: #ff5f6d; }
        .card button { background: #4caf50; color: #fff; border: none; padding: 10px 20px; margin-bottom: 15px; border-radius: 8px; cursor: pointer; }
        .card button:hover { background: #43a047; }
        .menu-heading { text-align: center; margin-top: 40px; font-size: 32px; }
    </style>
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

    <!-- Hero Section -->
    <section id="home" class="hero">
        <h1>Welcome to FineDine</h1>
        <p>Delight in every bite 🍣</p>
       <button class="scroll-btn" onclick="location.href='menu.jsp#menu'">
           Explore Menu ↓
       </button>
</section>

    <!-- Menu Section -->
    <section id="menu">
        <h2 class="menu-heading">Our Special Dishes</h2>
        <div class="menu-container">
            <div class="card">
                <img src="images/drink1.jpeg" alt="Pasta">
                <h3>Pina Colada</h3>
                <p>A refreshing tropical Pina Colada made with fresh pineapple juice,
                 creamy coconut milk, and natural sweeteners - hydrating, nutritious, and
                 bursting with island flavor.</p>
                <span>Rs 170.00</span>
            </div>
            <div class="card">
                <img src="images/food8.jpeg" alt="Pizza">
                <h3>Alfredo Pasta</h3>
                <p>Creamy Alfredo Pasta cooked with fresh cream,
                high-quality durum wheat pasta, saut‚ed garlic, and herbs -
                rich, comforting, and made with balanced healthy ingredients.</p>
                <span>Rs 250.00</span>

            </div>
            <div class="card">
                <img src="images/food9.jpeg" alt="Drink">
                <h3>Tempura Sushi</h3>
                <p>Crispy Tempura Sushi rolled with fresh vegetables, lightly battered tempura,
                vinegar-seasoned rice, and seaweed sheets - a delightful fusion of crunch and nutrition.</p>
                <span>Rs 430.00</span>
            </div>
        </div>

    </section>
    <section style="text-align:center; padding:40px 0;">
        <button class="scroll-btn" onclick="location.href='menu.jsp#menu'">
            Explore More
        </button>
    </section>

</body>
</html>