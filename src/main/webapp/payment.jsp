<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    // Safely read the amount
    String amountStr = request.getParameter("amount");
    double amount = 0;

    if (amountStr != null && !amountStr.isEmpty()) {
        try {
            amount = Double.parseDouble(amountStr);
        } catch (Exception e) {
            response.sendRedirect("viewCart.jsp?error=invalidAmount");
            return;
        }
    } else {
        response.sendRedirect("order_success.jsp?error=noAmount");
        return;
    }
%>

<html>
<head>
<title>Payment | FineDine</title>
<style>
.container {
    width: 450px; margin: auto; background: #fff; margin-top: 40px;
    padding: 30px; border-radius: 12px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
}
input, select {
    width: 100%; padding: 10px; margin: 10px 0;
    border-radius: 6px; border: 1px solid #aaa;
}
.pay-btn {
    width: 100%; padding: 12px; background: #ff5f6d;
    color: white; border: none; border-radius: 8px;
    cursor: pointer; font-size: 16px;
}
.pay-btn:hover { background: #e34a57; }
</style>
</head>
<body>

<div class="container">
<h2 style="text-align:center;">Delivery Information</h2>

<form action="placeOrder.jsp" method="post">
    <input type="text" name="block" placeholder="House / Block No." required>
    <input type="text" name="lane" placeholder="Street / Lane" required>
    <input type="text" name="city" placeholder="City" required>
    <input type="text" name="pincode" placeholder="Pincode" required>
    <input type="text" name="phone" placeholder="Phone Number" required>

    <label><b>Payment Method:</b></label>
    <select name="payment_method" required>
        <option value="">Select Payment Method</option>
        <option value="COD">Cash on Delivery (COD)</option>
        <option value="UPI">UPI</option>
    </select>

    <!-- safely passing the validated amount -->
    <input type="hidden" name="amount" value="<%= amount %>">

    <button class="pay-btn" type="submit">Place Order</button>
</form>

</div>
</body>
</html>