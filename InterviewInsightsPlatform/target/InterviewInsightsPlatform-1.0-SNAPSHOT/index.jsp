<%-- 
    Document   : index
    Created on : 21 Mar 2026, 6:20:23 pm
    Author     : jas03
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Index Page</title>
        <link rel="stylesheet" href="styles.css">

    </head>
    <body>
        <div class="auth-page">
<div class="form-box">
    <h2>Login</h2>

    <form action="LoginServlet" method="post">
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <button class="btn">Login</button>
    </form>

    <p style="text-align:center; margin-top: 10px;">Don't have an Account? <a href="register.jsp">Register</a></p>
</div> 
        </div></body>
</html>
