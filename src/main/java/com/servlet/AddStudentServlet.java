package com.servlet;


import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.dao.HostelDAO;
@WebServlet("/addStudent")

public class AddStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("studentId"));
        String name = request.getParameter("studentName");
        String room = request.getParameter("roomNumber");
        String date = request.getParameter("admissionDate");
        double paid = Double.parseDouble(request.getParameter("feesPaid"));
        double pending = Double.parseDouble(request.getParameter("pendingFees"));

        HostelDAO dao = new HostelDAO();

        if(dao.addStudent(id, name, room, date, paid, pending)) {
            response.sendRedirect("success.jsp");
        }
        else {
            response.getWriter().println("Error adding student");
        }
    }
}