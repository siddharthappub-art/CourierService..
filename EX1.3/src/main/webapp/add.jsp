<%@ page import="EX13.Courier" %>
<%@ page import="EX13.CourierDAO" %>

<%
String sender = request.getParameter("sender");
String weightValue = request.getParameter("weight");
String destination = request.getParameter("destination");
String chargeValue = request.getParameter("charge");

if(sender == null || weightValue == null ||
   destination == null || chargeValue == null) {

    out.println("Please submit all courier details through add.html.");

} else {

    double weight = Double.parseDouble(weightValue);
    double charge = Double.parseDouble(chargeValue);

    Courier c = new Courier(
        0, sender, weight, destination, charge
    );

    CourierDAO dao = new CourierDAO();

    try {
        dao.addCourier(c);
        response.sendRedirect("list.jsp");
    }
    catch(Exception e) {
        out.println("Database Error: " + e.getMessage());
    }
}
%>