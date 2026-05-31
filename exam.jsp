<%@ page import="java.sql.*" %>
<%@ page import="com.exam.dao.DBConnection" %>

<html>
<body>

<h2>Online Exam</h2>

<form action="ResultServlet" method="post">

<%

Connection con = DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement("SELECT * FROM questions");

ResultSet rs = ps.executeQuery();

while(rs.next()) {

%>

<p><%= rs.getString("question") %></p>

<input type="radio"
name="<%= rs.getInt("id") %>"
value="<%= rs.getString("option1") %>">

<%= rs.getString("option1") %><br>

<input type="radio"
name="<%= rs.getInt("id") %>"
value="<%= rs.getString("option2") %>">

<%= rs.getString("option2") %><br>

<input type="radio"
name="<%= rs.getInt("id") %>"
value="<%= rs.getString("option3") %>">

<%= rs.getString("option3") %><br>

<input type="radio"
name="<%= rs.getInt("id") %>"
value="<%= rs.getString("option4") %>">

<%= rs.getString("option4") %><br><br>

<%
}
%>

<input type="submit" value="Submit Exam">

</form>

</body>
</html>