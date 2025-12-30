<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // USER AUTH CHECK
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    int productId = Integer.parseInt(request.getParameter("product_id"));

    // Get / Create Cart in Session (HashMap<product_id, quantity>)
    HashMap<Integer, Integer> cart = (HashMap<Integer, Integer>) session.getAttribute("cart");
    if (cart == null) {
        cart = new HashMap<>();
    }

    // Increase quantity if exists OR add new product
    if (cart.containsKey(productId)) {
        cart.put(productId, cart.get(productId) + 1);
    } else {
        cart.put(productId, 1);
    }

    // Save back to session
    session.setAttribute("cart", cart);

    // Redirect to menu.jsp showing popup success message
    response.sendRedirect("menu.jsp?added=true");
%>