<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
    <title>Employee Dashboard | Leave Management System</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .navbar {
            background-color: #007bff;
            color: white;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar h2 {
            margin: 0;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            background-color: #dc3545;
            padding: 8px 15px;
            border-radius: 5px;
        }

        .navbar a:hover {
            background-color: #b02a37;
        }

        h3 {
            text-align: center;
            margin-top: 20px;
        }

        table {
            width: 85%;
            margin: 30px auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 8px;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:hover {
            background-color: #f2f2f2;
        }

        .btn-container {
            text-align: center;
            margin-top: 20px;
        }

        .btn {
            text-decoration: none;
            background-color: #007bff;
            color: white;
            padding: 10px 18px;
            border-radius: 5px;
            margin: 0 10px;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .message {
            text-align: center;
            color: green;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="navbar">
    <h2>Welcome, <%= emp.getName() %>!</h2>
    <a href="logout">Logout</a>
</div>

<h3>Your Leave History</h3>

<c:if test="${not empty message}">
    <p class="message">${message}</p>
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
            <td>
                <c:choose>
                    <c:when test="${leave.status == 'Approved'}">
                        <span style="color:green;font-weight:bold;">Approved</span>
                    </c:when>
                    <c:when test="${leave.status == 'Rejected'}">
                        <span style="color:red;font-weight:bold;">Rejected</span>
                    </c:when>
                    <c:otherwise>
                        <span style="color:orange;font-weight:bold;">Pending</span>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
</table>

<div class="btn-container">
    <a href="applyLeave" class="btn">Apply New Leave</a>
</div>

</body>
</html>
