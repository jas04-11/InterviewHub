/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.interviewinsightsplatform;

import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import jakarta.servlet.http.*;
import java.sql.*;
@WebServlet("/DeletePostServlet")

public class DeletePostServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws IOException {

        try {
            HttpSession session = req.getSession();
            int userId = (int) session.getAttribute("userId");

            int id = Integer.parseInt(req.getParameter("id"));

            Connection con = DBConnection.getConnection();

            PreparedStatement check = con.prepareStatement(
                "SELECT user_id FROM posts WHERE id=?"
            );
            check.setInt(1, id);
            ResultSet rs = check.executeQuery();

            if(rs.next() && rs.getInt("user_id") == userId){

                PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM posts WHERE id=?"
                );
                ps.setInt(1, id);
                ps.executeUpdate();
            }

            res.sendRedirect("dashboard.jsp");

        } catch(IOException | NumberFormatException | SQLException e){}
    }
}