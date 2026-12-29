<%@ page import="java.util.*" %>
<%@ page import="EX13.Courier" %>
<%@ page import="EX13.CourierDAO" %>

<html>
<head>
    <title>Courier Records</title>
</head>
<body>

<h2>Courier Records</h2>

<table border="1" cellpadding="10">

<tr>
    <th>ID</th>
    <th>Sender Name</th>
    <th>Weight</th>
    <th>Destination</th>
    <th>Courier Charge</th>
</tr>

<%
try {

    CourierDAO dao = new CourierDAO();

    List<Courier> list = dao.getAllCouriers();

    for(Courier c : list) {
%>

<tr>
    <td><%= c.getId() %></td>
    <td><%= c.getSender() %></td>
    <td><%= c.getWeight() %></td>
    <td><%= c.getDestination() %></td>
    <td><%= c.getCharge() %></td>
</tr>

<%
    }

}
catch(Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

</table>

<br>

<a href="add.html">Add New Courier</a>

</body>
</html>