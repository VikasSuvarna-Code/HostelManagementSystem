package com.servlet;



import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.dao.DBConnection;

@WebServlet("/updateStudent")
public class UpdateStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id=Integer.parseInt(request.getParameter("studentId"));
            String name=request.getParameter("studentName");

            Connection con=DBConnection.getConnection();

            PreparedStatement ps=con.prepareStatement(
            "update HostelStudents set StudentName=? where StudentID=?");

            ps.setString(1,name);
            ps.setInt(2,id);

            int i=ps.executeUpdate();

            if(i>0)
                response.getWriter().println("Student Updated");
            else
                response.getWriter().println("Student Not Found");

            con.close();

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}