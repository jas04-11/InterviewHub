<%-- 
    Document   : dashboard
    Created on : 21 Mar 2026, 6:21:46 pm
    Author     : jas03
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,com.mycompany.interviewinsightsplatform.DBConnection" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Dashboard Page</title>
        <link rel="stylesheet" href="styles.css">

    </head>
    <body>

<%
if(session.getAttribute("userId")==null){
    response.sendRedirect("index.jsp");
}
%>

<div class="container">
<h2>Latest Interview Experiences</h2>

<%
Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement(
"SELECT posts.*, users.name FROM posts JOIN users ON posts.user_id=users.id ORDER BY id DESC"
);

ResultSet rs = ps.executeQuery();
int uid = (int)session.getAttribute("userId");

while(rs.next()){
%>

<div class="card">
    <h3><%=rs.getString("company")%> — <%=rs.getString("role")%></h3>
    <p><%=rs.getString("experience")%></p>
    <small>Shared by <b><%=rs.getString("name")%></b></small><br><br>

    <% if(uid == rs.getInt("user_id")) { %>
        <a class="btn" href="editPost.jsp?id=<%=rs.getInt("id")%>">Edit</a>
        <a class="btn" href="DeletePostServlet?id=<%=rs.getInt("id")%>">Delete</a>
    <% } %>
</div>

<% } %>
</div>    </body>
</html>
