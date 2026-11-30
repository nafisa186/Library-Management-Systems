<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.library.util.DBConnection" %>
<%
    int books = 0, students = 0, issued = 0;
    try (Connection con = DBConnection.getConnection();
         Statement st = con.createStatement()) {
        try (ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM books")) { if (rs.next()) books = rs.getInt(1); }
        try (ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM students")) { if (rs.next()) students = rs.getInt(1); }
        try (ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM issue_return WHERE status='ISSUED'")) { if (rs.next()) issued = rs.getInt(1); }
    } catch (Exception e) { request.setAttribute("dbError", e.getMessage()); }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard | Library</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<main class="container">
    <div class="page-heading">
        <div><p class="eyebrow">OVERVIEW</p><h1>Library Dashboard</h1><p class="muted">Welcome, <%= session.getAttribute("admin") %>.</p></div>
    </div>
    <% if (request.getAttribute("dbError") != null) { %>
        <div class="alert error">Database error: <%= request.getAttribute("dbError") %></div>
    <% } %>
    <section class="stats">
        <article class="stat-card"><span>Total book titles</span><strong><%= books %></strong></article>
        <article class="stat-card"><span>Registered students</span><strong><%= students %></strong></article>
        <article class="stat-card"><span>Currently issued</span><strong><%= issued %></strong></article>
    </section>
    <section class="panel">
        <h2>Quick actions</h2>
        <div class="quick-links">
            <a class="btn primary" href="books">Manage books</a>
            <a class="btn secondary" href="students">Manage students</a>
            <a class="btn secondary" href="transactions.jsp">Issue / Return</a>
        </div>
    </section>
</main>
</body>
</html>
