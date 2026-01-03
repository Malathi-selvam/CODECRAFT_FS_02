<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Login | Leave Management System</title>
    <style>
        body { font-family: Arial; background-color: #f7f7f7; }
        .container { width: 350px; margin: 100px auto; background: white; padding: 20px; border-radius: 10px; box-shadow: 0 0 10px gray; }
        h2 { text-align: center; }
        input { width: 100%; padding: 10px; margin: 10px 0; }
        button { width: 100%; padding: 10px; background: #007bff; border: none; color: white; cursor: pointer; border-radius: 5px; }
        .error { color: red; text-align: center; }
    </style>
</head>
<body>
<div class="container">
    <h2>Login</h2>
    <!-- ✅ Make sure this matches the controller's @PostMapping -->
   <form action="checkLogin" method="post">

        <input type="email" name="email" placeholder="Email" required/>
        <input type="password" name="password" placeholder="Password" required/>
        <button type="submit">Login</button>
    </form>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
    <p class="error"><%= error %></p>
    <% } %>
</div>
</body>
</html>

