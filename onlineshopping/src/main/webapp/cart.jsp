<%@ page import="java.util.*" %>

<%
List<String> cart = (List<String>) session.getAttribute("cart");

if(cart == null){
    cart = new ArrayList<>();
}

String[] items = request.getParameterValues("product");

if(items != null){
    for(String item : items){
        cart.add(item);
    }
}

session.setAttribute("cart", cart);
%>

<html>
<body>

<h2>Your Cart</h2>

<%
if(cart.isEmpty()){
    out.println("Cart is empty");
}else{
    for(String item : cart){
        out.println(item + "<br>");
    }
}
%>

<br><br>

<a href="products.jsp">Add More Products</a><br><br>
<a href="checkout.jsp">Checkout</a>

</body>
</html>