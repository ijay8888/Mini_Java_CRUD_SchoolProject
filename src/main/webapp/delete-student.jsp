<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Delete Student</title>
<style>
  body {
      font-family: Arial, sans-serif;
      background: #f0f2f5;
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
      text-align: center;
  }
  h2 {
      margin-bottom: 20px;
      color: #333;
  }
  button {
      padding: 10px 20px;
      border: none;
      border-radius: 6px;
      cursor: pointer;
      font-weight: bold;
      margin: 10px;
  }
  .btn-danger {
      background: #dc3545;
      color: white;
  }
  .btn-danger:hover {
      background: #a71d2a;
  }
  .btn-secondary {
      background: #6c757d;
      color: white;
  }
  .btn-secondary:hover {
      background: #565e64;
  }
</style>
</head>
<body>
<div class="form-container">
  <h2>Delete Student</h2>
  <p>Are you sure you want to delete this student?</p>
  <form action="students" method="get">
    <input type="hidden" name="action" value="delete">
    <input type="hidden" name="rollNo" value="<%= request.getParameter("rollNo") %>">
    <button type="submit" class="btn-danger">Yes, Delete</button>
    <a href="students"><button type="button" class="btn-secondary">Cancel</button></a>
  </form>
</div>
</body>
</html>
