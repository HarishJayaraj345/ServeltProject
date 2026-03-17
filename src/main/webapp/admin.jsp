<%@ page import="java.sql.*" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="com.Product.DBConnection" %>
<style>
body {
    background: #f1f3f5;
    font-family: Arial, sans-serif;
    color: #212529;
}

h2, h3 {
    text-align: center;
    color: #084298;
}

table {
    width: 100%;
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
    padding: 6px;
}

input[type=text] {
    width: 100%;
    padding: 6px;
    border: 1px solid #ced4da;
}

button {
    background: #0d6efd;
    color: #ffffff;
    border: none;
    padding: 5px 10px;
    cursor: pointer;
    border-radius: 4px;
}

button:hover {
    background: #084298;
}

a.delete {
    color: #000000;
    font-weight: bold;
    text-decoration: none;
}

.logout {
    color: #0d6efd;
    font-weight: bold;
}
</style>

<%
HttpSession session1 = request.getSession(false);
if(session1 == null || !"admin".equals(session1.getAttribute("role"))) {
    response.sendRedirect("index.html");
    return;
}
%>

<h2>Admin Dashboard</h2>

<!-- ADD PRODUCT -->
<h3>Add Product</h3>
<form action="ProductServlet" method="post">
    <input type="hidden" name="action" value="add">
    Name: <input type="text" name="name" required>
    Price: <input type="text" name="price" required>
    Qty: <input type="text" name="qty" required>
    <input type="submit" value="Add">
</form>

<hr>

<!-- VIEW + UPDATE + DELETE -->
<h3>All Products</h3>
<table border="1">
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Price</th>
    <th>Qty</th>
    <th>Update</th>
    <th>Delete</th>
</tr>

<%
try {
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM products");

    while(rs.next()) {
%>
<tr>
<form action="ProductServlet" method="post">
    <td>
        <%= rs.getInt("id") %>
        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
    </td>
    <td>
        <input type="text" name="name" value="<%= rs.getString("name") %>">
    </td>
    <td>
        <input type="text" name="price" value="<%= rs.getDouble("price") %>">
    </td>
    <td>
        <input type="text" name="qty" value="<%= rs.getInt("quantity") %>">
    </td>
    <td>
        <input type="hidden" name="action" value="update">
        <input type="submit" value="Update">
    </td>
    <td>
        <a href="ProductServlet?action=delete&id=<%= rs.getInt("id") %>"
           onclick="return confirm('Are you sure?')">
           Delete
        </a>
    </td>
</form>
</tr>
<%
    }
    con.close();
} catch(Exception e) {
    out.println("Error: " + e.getMessage());
}
%>
</table>

<br>
<a href="LogoutServlet">Logout</a>