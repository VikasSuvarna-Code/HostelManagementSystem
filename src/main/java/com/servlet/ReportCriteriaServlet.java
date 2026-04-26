package com.servlet;



import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/reportCriteria")
public class ReportCriteriaServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String type=request.getParameter("reportType");

        request.setAttribute("reportType", type);
        request.setAttribute("roomNumber",
                request.getParameter("roomNumber"));
        request.setAttribute("startDate",
                request.getParameter("startDate"));
        request.setAttribute("endDate",
                request.getParameter("endDate"));

        request.getRequestDispatcher("report_result.jsp")
               .forward(request,response);
    }
}