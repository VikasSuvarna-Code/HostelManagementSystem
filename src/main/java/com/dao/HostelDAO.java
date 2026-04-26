package com.dao;



import java.sql.Connection;
import java.sql.PreparedStatement;

public class HostelDAO {

    public boolean addStudent(int id, String name, String room,
                              String date, double paid, double pending) {

        try {
            Connection con = DBConnection.getConnection();

            System.out.println("Database Connected");

            String query = "INSERT INTO HostelStudents VALUES (?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, id);
            ps.setString(2, name);
            ps.setString(3, room);
            ps.setString(4, date);
            ps.setDouble(5, paid);
            ps.setDouble(6, pending);

            int rows = ps.executeUpdate();

            System.out.println("Rows inserted: " + rows);

            con.close();

            return rows > 0;

        } catch(Exception e) {
            System.out.println("ERROR:");
            e.printStackTrace();
        }

        return false;
    }
}