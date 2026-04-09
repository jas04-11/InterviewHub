<%-- 
    Document   : editPost
    Created on : 21 Mar 2026, 6:25:15 pm
    Author     : jas03
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,com.mycompany.interviewinsightsplatform.DBConnection" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Post Page</title>
        <link rel="stylesheet" href="styles.css">

    </head>
    <body>

<%
int id = Integer.parseInt(request.getParameter("id"));
Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement("SELECT * FROM posts WHERE id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();

if((int)session.getAttribute("userId") != rs.getInt("user_id")){
    response.sendRedirect("dashboard.jsp");
}
%>

<div class="main-page">
<div class="form-box">
<h2>Edit Experience</h2>

<form action="UpdatePostServlet" method="post">
    <input type="hidden" name="id" value="<%=id%>">
    <input type="text" name="company" value="<%=rs.getString("company")%>">
    <input type="text" name="role" value="<%=rs.getString("role")%>">
    <textarea name="experience"><%=rs.getString("experience")%></textarea>
    <button class="btn">Update</button>
</form>

</div>
</div>    </body>
</html>
