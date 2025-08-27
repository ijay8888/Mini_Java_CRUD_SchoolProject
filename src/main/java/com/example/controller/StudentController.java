package com.example.controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.example.model.Student;
import com.example.dao.StudentDAO;

@WebServlet("/students")
public class StudentController extends HttpServlet {
	
	private StudentDAO dao = new StudentDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {
                int rollNo = Integer.parseInt(request.getParameter("rollNo"));
                String name = request.getParameter("name");
                String className = request.getParameter("className");
                dao.addStudent(new Student(rollNo, name, className));
                
            } else if ("update".equals(action)) {
            	int oldRollNo = Integer.parseInt(request.getParameter("oldRollNo"));
                int newRollNo = Integer.parseInt(request.getParameter("rollNo"));  
                String name = request.getParameter("name");
                String className = request.getParameter("className");

                Student student = new Student(newRollNo, name, className);
                dao.updateStudent(oldRollNo, student);  
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("students");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int rollNo = Integer.parseInt(request.getParameter("rollNo"));
            dao.deleteStudent(rollNo);
            response.sendRedirect("students");
        } else {
            List<Student> students = dao.getAllStudents();
            request.setAttribute("students", students);
            RequestDispatcher rd = request.getRequestDispatcher("list-students.jsp");
            rd.forward(request, response);
        }
    }
}
    
