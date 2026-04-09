<%-- 
    Document   : addPost
    Created on : 21 Mar 2026, 6:24:11 pm
    Author     : jas03
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Post Page</title>
        <link rel="stylesheet" href="styles.css">

    </head>
    <body>

<div class="main-page">
    <div class="form-box">
        <h2>Add Experience</h2>

        <form action="AddPostServlet" method="post">
            <input type="text" name="company" placeholder="Company Name" required>
            <input type="text" name="role" placeholder="Role" required>
            <textarea name="experience" placeholder="Share your experience..." required></textarea>
            <button class="btn">Post</button>
        </form>
    </div>
</div>

</div>
</div>    </body>
</html>
