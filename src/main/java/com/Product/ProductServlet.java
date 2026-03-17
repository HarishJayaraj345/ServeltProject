package com.Product;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ProductServlet")
public class ProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            Connection con = DBConnection.getConnection();

            // ADD
            if ("add".equals(action)) {
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO products(name, price, quantity) VALUES(?,?,?)"
                );
                ps.setString(1, request.getParameter("name"));
                ps.setDouble(2, Double.parseDouble(request.getParameter("price")));
                ps.setInt(3, Integer.parseInt(request.getParameter("qty")));
                ps.executeUpdate();
            }

            // UPDATE
            else if ("update".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));
                String name = request.getParameter("name");
                double price = Double.parseDouble(request.getParameter("price"));
                int qty = Integer.parseInt(request.getParameter("qty"));

                PreparedStatement ps = con.prepareStatement(
                    "UPDATE products SET name=?, price=?, quantity=? WHERE id=?"
                );

                ps.setString(1, name);
                ps.setDouble(2, price);
                ps.setInt(3, qty);
                ps.setInt(4, id);

                ps.executeUpdate();
            }

            con.close();
            response.sendRedirect("admin.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("delete".equals(action)) {
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM products WHERE id=?"
                );
                ps.setInt(1, Integer.parseInt(request.getParameter("id")));
                ps.executeUpdate();
                con.close();
            }
            response.sendRedirect("admin.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}