<%@ page import="EX12.Sender" %>

<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String address = request.getParameter("address");

Sender s = new Sender();

s.setDetails(name, email, address);

session.setAttribute("sender", s);

response.sendRedirect("home.jsp");
%>