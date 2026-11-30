<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,com.library.model.Book" %>
<%
    List<Book> books = (List<Book>) request.getAttribute("books");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Books | Library</title><link rel="stylesheet" href="css/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<main class="container">
    <div class="page-heading"><div><p class="eyebrow">COLLECTION</p><h1>Book Management</h1><p class="muted">Add, search and manage library books.</p></div></div>
    <% if (request.getParameter("success") != null) { %><div class="alert success">Action completed successfully.</div><% } %>
    <% if (request.getParameter("error") != null) { %><div class="alert error"><%= request.getParameter("error") %></div><% } %>
    <section class="panel">
        <h2>Add a book</h2>
        <form action="books" method="post" class="form-grid">
            <input name="title" placeholder="Book title" required>
            <input name="author" placeholder="Author" required>
            <input name="category" placeholder="Category">
            <input name="totalCopies" type="number" min="1" placeholder="Copies" required>
            <button class="btn primary" type="submit">Add book</button>
        </form>
    </section>
    <section class="panel">
        <div class="section-row"><h2>Book list</h2>
            <form action="books" method="get" class="search-form"><input name="q" placeholder="Search title or author"><button class="btn secondary">Search</button></form>
        </div>
        <div class="table-wrap"><table><thead><tr><th>ID</th><th>Title</th><th>Author</th><th>Category</th><th>Total</th><th>Available</th><th>Action</th></tr></thead><tbody>
        <% if (books != null && !books.isEmpty()) { for (Book b : books) { %>
            <tr><td><%= b.getBookId() %></td><td><%= b.getTitle() %></td><td><%= b.getAuthor() %></td><td><%= b.getCategory() %></td><td><%= b.getTotalCopies() %></td><td><%= b.getAvailableCopies() %></td>
            <td><form action="books" method="post" onsubmit="return confirm('Delete this book?')"><input type="hidden" name="action" value="delete"><input type="hidden" name="bookId" value="<%= b.getBookId() %>"><button class="btn danger small">Delete</button></form></td></tr>
        <% } } else { %><tr><td colspan="7">No books found. Add your first book above.</td></tr><% } %>
        </tbody></table></div>
    </section>
</main>
</body>
</html>
