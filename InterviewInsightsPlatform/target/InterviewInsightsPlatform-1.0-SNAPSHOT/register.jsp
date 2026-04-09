<%-- 
    Document   : register
    Created on : 21 Mar 2026, 6:21:11 pm
    Author     : jas03
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Page</title>
                <link rel="stylesheet" href="styles.css">

    </head>
    <body>
        <div class="auth-page">

<div class="form-box">
    <h2>Create Account</h2>

    <form action="RegisterServlet" method="post">
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email Address" required>
        <input type="password" name="password" placeholder="Password" required>
        <button class="btn">Register</button>
    </form>
        <p style="text-align:center; margin-top: 10px;">Already have an Account? <a href="index.jsp">Login</a></p>

</div>
        </div>
    </body>
</html>
