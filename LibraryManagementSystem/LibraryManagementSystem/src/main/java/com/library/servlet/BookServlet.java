package com.library.servlet;

import com.library.dao.BookDAO;
import com.library.model.Book;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/books")
public class BookServlet extends HttpServlet {
    private final BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("books", bookDAO.findAll(request.getParameter("q")));
            request.getRequestDispatcher("/books.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Could not load books.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        try {
            if ("delete".equals(action)) {
                bookDAO.delete(Integer.parseInt(request.getParameter("bookId")));
            } else {
                String title = request.getParameter("title");
                String author = request.getParameter("author");
                String category = request.getParameter("category");
                int copies = Integer.parseInt(request.getParameter("totalCopies"));
                if (title == null || title.isBlank() || author == null || author.isBlank() || copies < 1) {
                    throw new IllegalArgumentException("Enter a title, author and at least one copy.");
                }
                Book book = new Book();
                book.setTitle(title.trim());
                book.setAuthor(author.trim());
                book.setCategory(category == null ? "" : category.trim());
                book.setTotalCopies(copies);
                bookDAO.add(book);
            }
            response.sendRedirect(request.getContextPath() + "/books?success=1");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/books?error=" +
                    java.net.URLEncoder.encode(e.getMessage(), java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}
