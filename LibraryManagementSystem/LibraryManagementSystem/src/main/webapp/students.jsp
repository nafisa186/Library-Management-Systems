<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,com.library.model.Student" %>
<% List<Student> students = (List<Student>) request.getAttribute("students"); %>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Students | Library</title><link rel="stylesheet" href="css/style.css"></head>
<body>
<%@ include file="navbar.jsp" %>
<main class="container">
    <div class="page-heading"><div><p class="eyebrow">MEMBERS</p><h1>Student Management</h1><p class="muted">Register students and maintain their details.</p></div></div>
    <% if (request.getParameter("success") != null) { %><div class="alert success">Student registered successfully.</div><% } %>
    <% if (request.getParameter("error") != null) { %><div class="alert error"><%= request.getParameter("error") %></div><% } %>
    <section class="panel"><h2>Register a student</h2>
        <form action="students" method="post" class="form-grid">
            <input name="name" placeholder="Student name" required>
            <input name="email" type="email" placeholder="Email address" required>
            <input name="phone" placeholder="Phone number">
            <button class="btn primary">Add student</button>
        </form>
    </section>
    <section class="panel"><h2>Student list</h2><div class="table-wrap"><table><thead><tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th></tr></thead><tbody>
    <% if (students != null && !students.isEmpty()) { for (Student s : students) { %>
        <tr><td><%= s.getStudentId() %></td><td><%= s.getName() %></td><td><%= s.getEmail() %></td><td><%= s.getPhone() %></td></tr>
    <% } } else { %><tr><td colspan="4">No students registered yet.</td></tr><% } %>
    </tbody></table></div></section>
</main>
</body>
</html>
