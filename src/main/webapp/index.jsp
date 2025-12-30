<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>FineDine | Customer Login</title>
    <link rel="stylesheet" type="text/css" href="css/index.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap');

        body {
            font-family: 'Inter', sans-serif;
            margin: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            background: url("images/bg2.jpeg") center/cover no-repeat fixed;
        }

        /* Soft overlay for subtle blur */
        body::before {
            content: '';
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background-color: rgba(255,255,255,0.1); /* very soft white overlay */
            backdrop-filter: blur(5px); /* mild blur */
            z-index: -1;
        }

        .login-container {
            background-color: rgba(255, 255, 255, 0.95); /* almost solid for visibility */
            padding: 45px 35px;
            width: 380px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            text-align: center;
            position: relative;
            z-index: 1;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .login-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 45px rgba(0,0,0,0.3);
        }

        h2 {
            font-size: 28px;
            font-weight: 700;
            color: #ff5f6d;
            margin-bottom: 25px;
            letter-spacing: 1px;
            text-shadow: 1px 1px 4px rgba(0,0,0,0.1);
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        input[type="email"], input[type="password"] {
            padding: 14px;
            border-radius: 12px;
            border: 1px solid #ddd;
            font-size: 16px;
            outline: none;
            transition: all 0.3s ease;
        }

        input[type="email"]:focus, input[type="password"]:focus {
            border-color: #ff5f6d;
            box-shadow: 0 0 10px rgba(255,95,109,0.4);
        }

        input[type="submit"] {
            padding: 14px;
            border-radius: 12px;
            border: none;
            font-size: 18px;
            font-weight: 700;
            color: white;
            background: linear-gradient(135deg, #ff5f6d, #ffc371);
            cursor: pointer;
            transition: all 0.3s ease;
        }

        input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(255,95,109,0.4);
        }

        .error-message {
            color: #ff3d4e;
            font-size: 14px;
            margin-top: 8px;
        }

        .signup {
            margin-top: 22px;
            font-size: 14px;
            color: #333;
        }

        .signup a {
            color: #ff5f6d;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .signup a:hover {
            color: #ffc371;
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Customer Login</h2>
        <form action="loginAction.jsp" method="post">
            <input type="email" name="email" placeholder="Enter Email" required>
            <input type="password" name="password" placeholder="Enter Password" required>
            <input type="submit" value="Login">
        </form>
        <%
            String error = (String) request.getAttribute("errorMessage");
            if (error != null) {
        %>
            <p class="error-message"><%= error %></p>
        <% } %>
        <div class="signup">
            <p>New user? <a href="signup.jsp">Create an account</a></p>
        </div>
    </div>
</body>
</html>