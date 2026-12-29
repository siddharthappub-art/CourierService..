<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String sender = request.getParameter("sender");
double weight = Double.parseDouble(request.getParameter("weight"));
String destination = request.getParameter("destination");


double rate = 0;

if(destination.equals("Local")) {
    rate = 30;
}
else if(destination.equals("National")) {
    rate = 60;
}
else {
    rate = 150;
}

double courierCharge = weight * rate;
double gst = courierCharge * 0.18;
double total = courierCharge + gst;


%>

<html> <head>     <title>Courier Result</title> </head> <body>


<h2>Courier Bill Details</h2>

Sender Name: <%= sender %> <br><br>
Parcel Weight: <%= weight %> kg <br><br>
Destination: <%= destination %> <br><br>
Courier Charge: Rs. <%= courierCharge %> <br><br>
GST (18%): Rs. <%= gst %> <br><br>

<h3>Total Amount: Rs. <%= total %></h3>


</body>
</html>
