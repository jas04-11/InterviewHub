<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,com.mycompany.interviewinsightsplatform.DBConnection" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile Page</title>
    <link rel="stylesheet" href="styles.css">
</head>

<body>

<div class="main-page">
<div style="width:70%;">

<%
int uid = (int)session.getAttribute("userId");
Connection con = DBConnection.getConnection();

/* USER INFO */
PreparedStatement userPs = con.prepareStatement("SELECT * FROM users WHERE id=?");
userPs.setInt(1, uid);
ResultSet userRs = userPs.executeQuery();
userRs.next();

/* TOTAL POSTS */
PreparedStatement countPs = con.prepareStatement("SELECT COUNT(*) FROM posts WHERE user_id=?");
countPs.setInt(1, uid);
ResultSet countRs = countPs.executeQuery();
countRs.next();
%>

<!-- PROFILE CARD -->
<div class="card" style="text-align:center;">
    <h2><%=userRs.getString("name")%></h2>
    <p><b>Email:</b> <%=userRs.getString("email")%></p>
    <p><b>Total Posts:</b> <%=countRs.getInt(1)%></p>
    <p><b>Joined On:</b> <%=userRs.getString("created_at")%></p>
</div>

<h2 style="text-align:center; margin-top:20px;">My Contributions</h2>

<%
/* USER POSTS */
PreparedStatement ps = con.prepareStatement("SELECT * FROM posts WHERE user_id=?");
ps.setInt(1, uid);
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<div class="card">
    <h3><%=rs.getString("company")%> - <%=rs.getString("role")%></h3>
    <p><%=rs.getString("experience")%></p>
</div>

<% } %>

</div>
</div>

</body>
</html>