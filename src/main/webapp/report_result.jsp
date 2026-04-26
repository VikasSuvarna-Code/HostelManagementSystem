<%@ page import="java.sql.*" %>
<%@ page import="com.dao.DBConnection" %>

<html>
<head>
<title>Report Results</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    background-color:#f4f6f9;
}

.card{
    border-radius:15px;
}
</style>

</head>

<body>

<div class="container mt-5">

    <div class="card shadow p-4">

        <h2 class="text-center text-primary mb-4">
            Report Results
        </h2>

        <table class="table table-bordered table-striped table-hover">

            <tr class="table-dark">
                <th>ID</th>
                <th>Name</th>
                <th>Room</th>
                <th>Date</th>
                <th>Pending Fees</th>
            </tr>

<%
try{
    String type=(String)request.getAttribute("reportType");

    Connection con=DBConnection.getConnection();
    PreparedStatement ps=null;

    if(type.equals("pending")){
        ps=con.prepareStatement(
        "select * from HostelStudents where PendingFees > 0");
    }

    else if(type.equals("room")){
        String room=(String)request.getAttribute("roomNumber");

        ps=con.prepareStatement(
        "select * from HostelStudents where RoomNumber=?");

        ps.setString(1, room);
    }

    else if(type.equals("date")){
        String start=(String)request.getAttribute("startDate");
        String end=(String)request.getAttribute("endDate");

        ps=con.prepareStatement(
        "select * from HostelStudents where AdmissionDate BETWEEN ? AND ?");

        ps.setString(1, start);
        ps.setString(2, end);
    }

    ResultSet rs=ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td><%= rs.getInt(1) %></td>
    <td><%= rs.getString(2) %></td>
    <td><%= rs.getString(3) %></td>
    <td><%= rs.getString(4) %></td>
    <td><%= rs.getDouble(6) %></td>
</tr>

<%
    }

    con.close();

}catch(Exception e){
    out.println(e);
}
%>

        </table>

        <div class="text-center mt-3">
            <a href="index.jsp" class="btn btn-primary">
                Back to Home
            </a>
        </div>

    </div>

</div>

</body>
</html>