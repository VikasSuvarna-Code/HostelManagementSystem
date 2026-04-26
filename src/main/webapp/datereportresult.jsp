<%@ page import="java.sql.*" %>
<%@ page import="com.dao.DBConnection" %>

<html>
<body>

<h2>Date Range Report</h2>

<table border="1">

<tr>
<th>ID</th>
<th>Name</th>
<th>Admission Date</th>
</tr>

<%
try{
    String start=request.getParameter("startDate");
    String end=request.getParameter("endDate");

    Connection con=DBConnection.getConnection();

    PreparedStatement ps=con.prepareStatement(
    "select * from HostelStudents where AdmissionDate BETWEEN ? AND ?");

    ps.setString(1,start);
    ps.setString(2,end);

    ResultSet rs=ps.executeQuery();

    while(rs.next()){
%>

<tr>
<td><%= rs.getInt(1) %></td>
<td><%= rs.getString(2) %></td>
<td><%= rs.getString(4) %></td>
</tr>

<%
    }

    con.close();

}catch(Exception e){
    out.println(e);
}
%>

</table>

</body>
</html>