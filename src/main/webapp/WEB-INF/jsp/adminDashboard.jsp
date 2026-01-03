<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial; background-color: #f2f2f2; }
        table { width: 90%; margin: 50px auto; border-collapse: collapse; background: white; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: center; }
        th { background-color: #28a745; color: white; }
        a.button { background: #007bff; color: white; padding: 6px 10px; border-radius: 4px; text-decoration: none; }
        a.reject { background: #dc3545; }
        .logout { text-align: center; margin: 20px; }
    </style>
</head>
<body>
<h2 style="text-align:center;">Admin Dashboard</h2>
<table>
    <tr>
        <th>Employee Email</th>
        <th>Reason</th>
        <th>From Date</th>
        <th>To Date</th>
        <th>Status</th>
        <th>Actions</th>
    </tr>
    <c:forEach var="leave" items="${leaves}">
        <tr>
            <td>${leave.employee.email}</td>
            <td>${leave.reason}</td>
            <td>${leave.fromDate}</td>
            <td>${leave.toDate}</td>
            <td>${leave.status}</td>
            <td>
                <c:if test="${leave.status eq 'Pending'}">
                    <a class="button" href="approve?id=${leave.id}">Approve</a>
                    <a class="button reject" href="reject?id=${leave.id}">Reject</a>
                </c:if>
            </td>
        </tr>
    </c:forEach>
</table>
<div class="logout">
    <a href="logout">Logout</a>
</div>
</body>
</html>
