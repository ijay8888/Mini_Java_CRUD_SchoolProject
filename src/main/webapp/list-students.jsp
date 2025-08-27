<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.model.Student" %>
<!DOCTYPE html>
<html>
<head>
<title>All Students</title>
<style>
  body {
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #74ebd5 0%, #9face6 100%);
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: flex-start;
      padding-top: 50px;
      height: 100vh;
  }
  .container {
      background: #fff;
      padding: 30px 40px;
      border-radius: 11px;
      box-shadow: 0px 6px 20px rgba(0,0,0,0.15);
      text-align: center;
      width: 700px;
      animation: fadeIn 0.6s ease-in-out;
  }
  h1 {
      margin-bottom: 20px;
      color: #333;
  }
  .topbar {
      display: flex;
      gap: 10px;
      justify-content: space-between;
      align-items: center;
      margin: 10px 0 20px;
  }
  .btn {
      padding: 6px 14px;
      border: none;
      border-radius: 5px;
      background: #007bff;
      color: #fff;
      text-decoration: none;
      font-weight: bold;
      margin-right: 8px;
      transition: 0.3s;
  }
  .btn:hover {
      background: #0056b3;
  }
  #search {
      padding: 10px;
      border: 1px solid #ddd;
      border-radius: 8px;
      width: 260px;
  }
  table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 10px;
  }
  th, td {
      padding: 12px;
      border-bottom: 1px solid #eee;
      text-align: center;
  }
  th {
      background: #007bff;
      color: #fff;
  }
  tr:hover {
      background: #f7f9ff;
  }
  .empty {
      padding: 20px;
      text-align: center;
      color: #666;
  }
  @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-20px); }
      to { opacity: 1; transform: translateY(0); }
  }
</style>
<script>
  function filterRows(){
    const q = document.getElementById('search').value.toLowerCase();
    document.querySelectorAll('tbody tr').forEach(tr=>{
      tr.style.display = tr.innerText.toLowerCase().includes(q) ? '' : 'none';
    });
  }
</script>
</head>
<body>
<div class="container">
  <h1>All Students</h1>
  <div class="topbar">
    <a class="btn" href="add-student.jsp">+ Add Student</a>
    <input id="search" type="text" onkeyup="filterRows()" placeholder="Search by any field...">
  </div>

  <table>
    <thead>
      <tr>
        <th>Roll No</th>
        <th>Name</th>
        <th>Class</th>
        <th>Action</th>
      </tr>
    </thead>
    <tbody>
      <%
        List<Student> list = (List<Student>) request.getAttribute("students");
        if (list != null && !list.isEmpty()) {
            for (Student s : list) {
      %>
      <tr>
        <td><%= s.getRollNo() %></td>
        <td><%= s.getName() %></td>
        <td><%= s.getClassName() %></td>
        
        <td>
        <!-- Update button -->
        <a class="btn" 
   			href="update-student.jsp?oldRollNo=<%= s.getRollNo() %>&rollNo=<%= s.getRollNo() %>&name=<%= s.getName() %>&className=<%= s.getClassName() %>">
   			Edit
		</a>

        <!-- Delete button -->
        <a class="btn" style="background:#dc3545;" 
           href="students?action=delete&rollNo=<%= s.getRollNo() %>" 
           onclick="return confirm('Are you sure you want to delete this student?');">
          Delete
        </a>
      </td>
      </tr>
      <%  }
         } else { %>
      <tr><td colspan="3" class="empty">No students found.</td></tr>
      <% } %>
    </tbody>
  </table>
</div>
</body>
</html>
