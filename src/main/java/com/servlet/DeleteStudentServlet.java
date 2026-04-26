package com.servlet;



import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.dao.DBConnection;

@WebServlet("/deleteStudent")
public class DeleteStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id=Integer.parseInt(request.getParameter("studentId"));

            Connection con=DBConnection.getConnection();

            PreparedStatement ps=con.prepareStatement(
            "delete from HostelStudents where StudentID=?");

            ps.setInt(1,id);

            int i=ps.executeUpdate();

            if(i>0)
                response.getWriter().println("Student Deleted");
            else
                response.getWriter().println("Student Not Found");

            con.close();

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}