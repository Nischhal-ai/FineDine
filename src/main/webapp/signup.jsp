<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>FineDine | Signup</title>
    <link rel="stylesheet" type="text/css" href="signup.css">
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
            background: url('images/bg2.jpeg') center/cover no-repeat fixed;
        }

        /* Soft blurred overlay for background */
        body::before {
            content: '';
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background-color: rgba(255,255,255,0.1);
            backdrop-filter: blur(5px);
            z-index: -1;
        }

        .signup-container {
            background-color: rgba(255, 255, 255, 0.95); /* mostly solid for visibility */
            padding: 45px 35px;
            width: 380px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            text-align: center;
            position: relative;
            z-index: 1;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .signup-container:hover {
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

        input[type="text"], input[type="email"], input[type="password"] {
            padding: 14px;
            border-radius: 12px;
            border: 1px solid #ddd;
            font-size: 16px;
            outline: none;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus {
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

        .login {
            margin-top: 22px;
            font-size: 14px;
            color: #333;
        }

        .login a {
            color: #ff5f6d;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .login a:hover {
            color: #ffc371;
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="signup-container">
        <h2>Create Account</h2>
        <form action="signupAction.jsp" method="post">
            <input type="text" name="name" placeholder="Full Name" required>
            <input type="email" name="email" placeholder="Email ID" required>
            <input type="password" name="password" placeholder="Password" required>
            <input type="submit" value="Sign Up">
        </form>

        <div class="login">
            <p>Already have an account? <a href="index.jsp">Login here</a></p>
        </div>
    </div>

</body>
</html>