package com.Product;

import java.sql.*;

public class DBConnection {

    private static Connection con;

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/product_db",
                "root",
                "4040"  
            );
        } catch(Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
