<%@ page import="java.util.*" %>

<%
List<String> cart = (List<String>) session.getAttribute("cart");
%>

<html>
<body>

<h2>Order Summary</h2>

<%
if(cart != null && !cart.isEmpty()){
    for(String item : cart){
        out.println(item + "<br>");
    }
}else{
    out.println("Your cart is empty");
}
%>

<br><br>

<a href="products.jsp">Continue Shopping</a>

</body>
</html>