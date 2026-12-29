
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="EX14.Student" %>

<%
    String name = request.getParameter("name");

    int m1 = Integer.parseInt(request.getParameter("mark1"));
    int m2 = Integer.parseInt(request.getParameter("mark2"));
    int m3 = Integer.parseInt(request.getParameter("mark3"));

    Student s = new Student();
    s.setDetails(name, m1, m2, m3);

    int total = m1 + m2 + m3;
    double average = total / 3.0;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Result</title>
</head>
<body>

    <h2>Student Result</h2>

    Name: <%= s.getName() %><br><br>

    Mark 1: <%= s.getMark1() %><br><br>

    Mark 2: <%= s.getMark2() %><br><br>

    Mark 3: <%= s.getMark3() %><br><br>

    Total: <%= total %><br><br>

    Average: <%= average %><br><br>

</body>
</html>
