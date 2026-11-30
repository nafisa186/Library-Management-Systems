<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*,com.library.util.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Issue and Return | Library</title><link rel="stylesheet" href="css/style.css"></head>
<body>
<%@ include file="navbar.jsp" %>
<main class="container">
    <div class="page-heading"><div><p class="eyebrow">CIRCULATION</p><h1>Issue / Return Books</h1><p class="muted">Use the database IDs shown in the Books and Students pages.</p></div></div>
    <% if (request.getParameter("success") != null) { %><div class="alert success">Transaction completed successfully.</div><% } %>
    <% if (request.getParameter("error") != null) { %><div class="alert error"><%= request.getParameter("error") %></div><% } %>
    <section class="panel"><h2>Record a transaction</h2>
        <form action="transactions" method="post" class="form-grid">
            <select name="action" required><option value="issue">Issue book</option><option value="return">Return book</option></select>
            <input type="number" name="bookId" min="1" placeholder="Book ID" required>
            <input type="number" name="studentId" min="1" placeholder="Student ID" required>
            <button class="btn primary">Submit</button>
        </form>
        <p class="hint">For a return, enter the same book ID and student ID used during issue.</p>
    </section>
    <section class="panel"><h2>Recent transactions</h2><div class="table-wrap"><table><thead><tr><th>Transaction ID</th><th>Book ID</th><th>Student ID</th><th>Issue date</th><th>Return date</th><th>Status</th></tr></thead><tbody>
    <%
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM issue_return ORDER BY issue_id DESC LIMIT 50");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
    %>
        <tr><td><%= rs.getInt("issue_id") %></td><td><%= rs.getInt("book_id") %></td><td><%= rs.getInt("student_id") %></td><td><%= rs.getDate("issue_date") %></td><td><%= rs.getDate("return_date") %></td><td><span class="status"><%= rs.getString("status") %></span></td></tr>
    <%      }
        } catch (Exception e) { %><tr><td colspan="6">Could not load transactions. Check database connection.</td></tr><% } %>
    </tbody></table></div></section>
</main>
</body>
</html>
