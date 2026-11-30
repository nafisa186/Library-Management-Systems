package com.library.servlet;

import com.library.dao.StudentDAO;
import com.library.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {
    private final StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("students", studentDAO.findAll());
            request.getRequestDispatcher("/students.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Could not load students.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Student s = new Student();
            s.setName(request.getParameter("name").trim());
            s.setEmail(request.getParameter("email").trim());
            s.setPhone(request.getParameter("phone").trim());
            if (s.getName().isBlank() || s.getEmail().isBlank()) {
                throw new IllegalArgumentException("Name and email are required.");
            }
            studentDAO.add(s);
            response.sendRedirect(request.getContextPath() + "/students?success=1");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/students?error=" +
                    java.net.URLEncoder.encode(e.getMessage(), java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}
