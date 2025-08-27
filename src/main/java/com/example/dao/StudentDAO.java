package com.example.dao;

import com.example.model.Student;
import com.example.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
	
    // CREATE
    public void addStudent(Student student) {
        String sql = "INSERT INTO students (rollNo, name, className) VALUES (?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, student.getRollNo());
            stmt.setString(2, student.getName());
            stmt.setString(3, student.getClassName());

            int rows = stmt.executeUpdate();
            System.out.println("Rows inserted: " + rows);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // READ
    public List<Student> getAllStudents() {
        List<Student> list = new ArrayList<>();
        String sql = "SELECT rollNo, name, className FROM students ORDER BY rollNo ASC";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                list.add(new Student(
                        rs.getInt("rollNo"),
                        rs.getString("name"),
                        rs.getString("className")
                ));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // UPDATE
    public void updateStudent(int oldRollNo, Student s) {
        String sql = "UPDATE students SET rollNo=?, name=?, className=? WHERE rollNo=?";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, s.getRollNo());       // new rollNo
            stmt.setString(2, s.getName());      // new name
            stmt.setString(3, s.getClassName()); // new class
            stmt.setInt(4, oldRollNo);           // WHERE oldRollNo

            stmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // DELETE
    public void deleteStudent(int rollNo) {
        String sql = "DELETE FROM students WHERE rollNo=?";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, rollNo);
            stmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
