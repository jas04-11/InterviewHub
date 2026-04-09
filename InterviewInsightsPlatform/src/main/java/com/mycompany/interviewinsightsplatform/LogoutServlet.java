/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.interviewinsightsplatform;

import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import jakarta.servlet.http.*;
@WebServlet("/LogoutServlet")

public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws IOException {
        req.getSession().invalidate();
        res.sendRedirect("index.jsp");
    }
}