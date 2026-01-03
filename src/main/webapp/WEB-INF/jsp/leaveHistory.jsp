<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Leave History</title>
    <style>
        body { font-family: Arial; background-color: #f5f7fa; }
        table { width: 80%; margin: 50px auto; border-collapse: collapse; background: white; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: center; }
        th { background-color: #007bff; color: white; }
        a { text-decoration: none; color: #007bff; }
        .msg { text-align:center; color:green; font-weight:bold; margin-top:20px; }
    </style>
</head>
<body>
<h2 style="text-align:center;">My Leave History</h2>

<c:if test="${not empty message}">
    <div class="msg">${message}</div>
</c:if>

<table>
    <tr>
        <th>Reason</th>
        <th>From Date</th>
        <th>To Date</th>
        <th>Status</th>
    </tr>
    <c:forEach var="leave" items="${leaves}">
        <tr>
            <td>${leave.reason}</td>
            <td>${leave.fromDate}</td>
            <td>${leave.toDate}</td>
            <td>${leave.status}</td>
        </tr>
    </c:forEach>
</table>

<div style="text-align:center;">
    <a href="applyLeave">Apply New Leave</a> | 
    <a href="logout">Logout</a>
</div>
</body>
</html>
