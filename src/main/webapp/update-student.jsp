<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.example.model.Student" %>
<!DOCTYPE html>
<html>
<head>
<title>Update Student</title>
<style>
  body {
      font-family: Arial, sans-serif;
      background: linear-gradient(135deg, #74ebd5 0%, #9face6 100%);;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
  }
  .form-container {
      background: #fff;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
      width: 400px;
  }
  h2 {
      margin-bottom: 20px;
      text-align: center;
      color: #333;
  }
  input, button {
      width: 100%;
      padding: 10px;
      margin: 8px 0;
      border: 1px solid #ddd;
      border-radius: 6px;
  }
  button {
      background: #007bff;
      color: white;
      border: none;
      cursor: pointer;
      font-weight: bold;
  }
  button:hover {
      background: #0056b3;
  }
</style>
</head>
<body>
<div class="form-container">
  <h2>Update Student</h2>
  <form action="students" method="post">
  <input type="hidden" name="action" value="update">
  <input type="hidden" name="oldRollNo" value="<%= request.getParameter("oldRollNo") %>">

  <label>Roll No:</label>
  <input type="text" name="rollNo" value="<%= request.getParameter("rollNo") %>" required><br>

  <label>Name:</label>
  <input type="text" name="name" value="<%= request.getParameter("name") %>" required><br>

  <label>Class:</label>
  <input type="text" name="className" value="<%= request.getParameter("className") %>" required><br>

  <button type="submit">Update</button>
</form>

</div>
</body>
</html>
