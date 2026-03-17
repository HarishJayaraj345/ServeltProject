package com.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		 String username = request.getParameter("username");
	        String password = request.getParameter("password");
	        String role = request.getParameter("role");

	        try {
	            Connection con = DBConnection.getConnection();
	            PreparedStatement ps =
	                con.prepareStatement(
	                "insert into users(username,password,role) values(?,?,?)");

	            ps.setString(1, username);
	            ps.setString(2, password);
	            ps.setString(3, role);

	            ps.executeUpdate();
                
	            response.sendRedirect("index.html"); // once register redirect to login

	        } catch(Exception e) {
	            e.printStackTrace();
	        }
	}

}
