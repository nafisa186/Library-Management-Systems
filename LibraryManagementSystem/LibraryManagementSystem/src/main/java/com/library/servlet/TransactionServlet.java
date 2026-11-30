package com.library.servlet;

import com.library.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/transactions")
public class TransactionServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        int bookId = Integer.parseInt(request.getParameter("bookId"));
        int studentId = Integer.parseInt(request.getParameter("studentId"));

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);
            try {
                if ("issue".equals(action)) {
                    try (PreparedStatement check = con.prepareStatement(
                            "SELECT available_copies FROM books WHERE book_id=? FOR UPDATE")) {
                        check.setInt(1, bookId);
                        try (ResultSet rs = check.executeQuery()) {
                            if (!rs.next() || rs.getInt(1) < 1) {
                                throw new SQLException("Book is unavailable.");
                            }
                        }
                    }
                    try (PreparedStatement update = con.prepareStatement(
                            "UPDATE books SET available_copies=available_copies-1 WHERE book_id=?");
                         PreparedStatement insert = con.prepareStatement(
                            "INSERT INTO issue_return(book_id,student_id,issue_date,status) VALUES(?,?,CURDATE(),'ISSUED')")) {
                        update.setInt(1, bookId);
                        update.executeUpdate();
                        insert.setInt(1, bookId);
                        insert.setInt(2, studentId);
                        insert.executeUpdate();
                    }
                } else if ("return".equals(action)) {
                    try (PreparedStatement find = con.prepareStatement(
                            "SELECT issue_id FROM issue_return WHERE book_id=? AND student_id=? AND status='ISSUED' ORDER BY issue_id LIMIT 1 FOR UPDATE")) {
                        find.setInt(1, bookId);
                        find.setInt(2, studentId);
                        try (ResultSet rs = find.executeQuery()) {
                            if (!rs.next()) throw new SQLException("No active issue found for this book and student.");
                            int issueId = rs.getInt(1);
                            try (PreparedStatement updateIssue = con.prepareStatement(
                                    "UPDATE issue_return SET status='RETURNED', return_date=CURDATE() WHERE issue_id=?");
                                 PreparedStatement updateBook = con.prepareStatement(
                                    "UPDATE books SET available_copies=available_copies+1 WHERE book_id=?")) {
                                updateIssue.setInt(1, issueId);
                                updateIssue.executeUpdate();
                                updateBook.setInt(1, bookId);
                                updateBook.executeUpdate();
                            }
                        }
                    }
                } else {
                    throw new SQLException("Unknown transaction.");
                }
                con.commit();
                response.sendRedirect(request.getContextPath() + "/transactions.jsp?success=1");
            } catch (Exception e) {
                con.rollback();
                response.sendRedirect(request.getContextPath() + "/transactions.jsp?error=" +
                        java.net.URLEncoder.encode(e.getMessage(), java.nio.charset.StandardCharsets.UTF_8));
            } finally {
                con.setAutoCommit(true);
            }
        } catch (Exception e) {
            throw new ServletException("Transaction failed.", e);
        }
    }
}
