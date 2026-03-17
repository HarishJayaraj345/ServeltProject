<%@ page import="java.sql.*" %>
<%@ page import="com.Product.DBConnection" %>
<style>
body {
    background: #f1f3f5;
    font-family: Arial, sans-serif;
    color: #212529;
}

h2 {
    text-align: center;
    color: #084298;
}

table {
    width: 70%;
    margin: auto;
    border-collapse: collapse;
    background: #ffffff;
}

th {
    background: #0d6efd;
    color: #ffffff;
    padding: 8px;
}

td {
    border: 1px solid #ced4da;
    padding: 8px;
    text-align: center;
}
</style>

<%
HttpSession session2 = request.getSession(false);
if (session2 == null || !"user".equals(session2.getAttribute("role"))) {
    response.sendRedirect("index.html");
    return;
}
%>

<h2>User Dashboard</h2>

<table border="1">
<tr>
    <th>Name</th>
    <th>Price</th>
    <th>Qty</th>
</tr>

<%
try {
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM products");

    while (rs.next()) {
%>
<tr>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getDouble("price") %></td>
    <td><%= rs.getInt("quantity") %></td>
</tr>
<%
    }
    con.close();
} catch (Exception e) {
    out.println("DB Error: " + e.getMessage());
}
%>
</table>

<br>
<a href="LogoutServlet">Logout</a>