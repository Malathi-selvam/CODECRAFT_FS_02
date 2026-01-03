<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.getin.Leave.Management.System.entity.Employee" %>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if (emp == null) {
        response.sendRedirect("login");
        return;
    }
%>
<html>
<head>
    <title>Apply Leave</title>
    <style>
        body { font-family: Arial; background-color: #f7f7f7; }
        .container { width: 400px; margin: 100px auto; background: white; padding: 20px; border-radius: 10px; box-shadow: 0 0 10px gray; }
        h2 { text-align: center; }
        input, textarea, select { width: 100%; padding: 10px; margin: 10px 0; }
        button { width: 100%; padding: 10px; background: #007bff; border: none; color: white; cursor: pointer; border-radius: 5px; }
    </style>
</head>
<body>
<div class="container">
    <h2>Apply Leave</h2>
    <c:if test="${not empty error}">
    <div style="color:red; text-align:center; font-weight:bold;">${error}</div>
</c:if>
    
    <form action="submitLeave" method="post">
        <label>Name:</label>
        <input type="text" name="name" value="<%= emp.getName() %>" readonly />

        <label>Email:</label>
        <input type="email" name="email" value="<%= emp.getEmail() %>" readonly />

        <label>From Date:</label>
        <input type="date" name="fromDate" required />

        <label>To Date:</label>
        <input type="date" name="toDate" required />

        <label>Reason:</label>
        <textarea name="reason" required></textarea>

        <button type="submit">Apply Leave</button>
    </form>

    <form action="logout" method="get">
        <button type="submit" style="background:#dc3545;">Logout</button>
    </form>
</div>
</body>
</html>
