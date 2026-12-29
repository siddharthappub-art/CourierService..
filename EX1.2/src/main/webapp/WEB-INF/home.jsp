<%@ page import="EX12.Sender" %>

<%
Sender s = (Sender) session.getAttribute("sender");

if(s == null) {
response.sendRedirect("login.html");
return;
}
%>

<html> <head>     <title>Sender Home</title> </head> <body>

<h2>Welcome Sender!</h2>

Sender Name: <%= s.getName() %>
<br>\<br>
Email: <%= s.getEmail() %>
<br><br>

Address: <%= s.getAddress() %>
<br><br>

<h3>Session Management Successful!\</h3>

</body> </html>
