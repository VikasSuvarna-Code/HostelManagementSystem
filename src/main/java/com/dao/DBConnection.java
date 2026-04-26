package com.dao;

import java.sql.*;



public class DBConnection {
    public static Connection getConnection() throws Exception {

        System.out.println("Trying to load driver...");

        Class.forName("com.mysql.cj.jdbc.Driver");

        System.out.println("Driver loaded successfully");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/hosteldb",
            "root",
            "#VikasSuvarna37"
        );

        System.out.println("Database connected");

        return con;
    }
}