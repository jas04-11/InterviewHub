/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.interviewinsightsplatform;

import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import jakarta.servlet.http.*;
import java.sql.*;
@WebServlet("/AddPostServlet")

public class AddPostServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws IOException {

        try {
            HttpSession session = req.getSession();
            int userId = (int) session.getAttribute("userId");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO posts(user_id,company,role,experience) VALUES(?,?,?,?)"
            );

            ps.setInt(1, userId);
            ps.setString(2, req.getParameter("company"));
            ps.setString(3, req.getParameter("role"));
            ps.setString(4, req.getParameter("experience"));

            ps.executeUpdate();
            res.sendRedirect("dashboard.jsp");

        } catch(IOException | SQLException e){}
    }
}