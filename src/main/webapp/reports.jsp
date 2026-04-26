<%@ page import="java.sql.*" %>
<%@ page import="com.dao.DBConnection" %>

<html>
<body>

<h2>Students with Pending Fees</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Pending Fees</th>
</tr>

<%
try{
    Connection con=DBConnection.getConnection();

    PreparedStatement ps=con.prepareStatement(
    "select * from HostelStudents where PendingFees > 0");

    ResultSet rs=ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td><%= rs.getInt(1) %></td>
    <td><%= rs.getString(2) %></td>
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

</body>
</html>