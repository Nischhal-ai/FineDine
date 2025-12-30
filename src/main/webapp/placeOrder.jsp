<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
String userEmail = (String) session.getAttribute("userEmail");
if (userEmail == null) {
    response.sendRedirect("index.jsp");
    return;
}

// Read form values
String address = request.getParameter("address");
String phone   = request.getParameter("phone");
String payment = request.getParameter("payment");

if(address == null || phone == null || payment == null){
    response.sendRedirect("payment.jsp?error=missing");
    return;
}

// --- GET CART (your actual cart format: productId → qty) ---
HashMap<Integer, Integer> cart =
    (HashMap<Integer, Integer>) session.getAttribute("cart");

if (cart == null || cart.isEmpty()) {
    response.sendRedirect("viewCart.jsp?empty=true");
    return;
}

double totalAmount = 0;

Connection con = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/finedine", "root", "admin"
    );
    con.setAutoCommit(false);

    // ---- CALCULATE TOTAL ----
    PreparedStatement psPrice = con.prepareStatement(
        "SELECT price FROM products WHERE id = ?"
    );

    for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
        int productId = entry.getKey();
        int qty = entry.getValue();

        psPrice.setInt(1, productId);
        ResultSet rsPrice = psPrice.executeQuery();
        if (rsPrice.next()) {
            totalAmount += rsPrice.getDouble("price") * qty;
        }
    }

    // ---- INSERT INTO ORDERS ----
    String q1 = "INSERT INTO orders (userEmail, address, phone, payment_method, amount, order_time) VALUES (?, ?, ?, ?, ?, NOW())";
    PreparedStatement ps1 = con.prepareStatement(q1, Statement.RETURN_GENERATED_KEYS);

    ps1.setString(1, userEmail);
    ps1.setString(2, address);
    ps1.setString(3, phone);
    ps1.setString(4, payment);
    ps1.setDouble(5, totalAmount);
    ps1.executeUpdate();

    ResultSet rs = ps1.getGeneratedKeys();
    int orderId = 0;

    if (rs.next()) {
        orderId = rs.getInt(1);
    } else {
        throw new Exception("Order ID not generated!");
    }

    // ---- INSERT ITEMS IN ORDER_ITEMS ----
    String q2 = "INSERT INTO order_items (order_id, product_id, quantity) VALUES (?, ?, ?)";
    PreparedStatement ps2 = con.prepareStatement(q2);

    for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
        ps2.setInt(1, orderId);
        ps2.setInt(2, entry.getKey());       // product_id
        ps2.setInt(3, entry.getValue());     // quantity
        ps2.addBatch();
    }

    ps2.executeBatch();
    con.commit();

    // CLEAR CART
    session.removeAttribute("cart");

    response.sendRedirect("orderSuccess.jsp?orderId=" + orderId);

} catch (Exception e) {
    try { if (con != null) con.rollback(); } catch (Exception ex) {}
    out.print("Order Failed: " + e.getMessage());
} finally {
    try { if (con != null) con.close(); } catch (Exception ex) {}
}
%>