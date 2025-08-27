<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Students App</title>
<style>
    body {
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ebd5 0%, #9face6 100%);
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }
    .container {
        background: #fff;
        padding: 40px 50px;
        border-radius: 15px;
        box-shadow: 0px 6px 20px rgba(0,0,0,0.15);
        text-align: center;
        width: 380px;
        animation: fadeIn 0.6s ease-in-out;
    }
    h1 {
        margin-bottom: 10px;
        color: #333;
    }
    p {
        margin-bottom: 25px;
        color: #555;
        font-size: 15px;
    }
    a.btn {
        display: inline-block;
        padding: 12px 18px;
        border-radius: 8px;
        text-decoration: none;
        background: #007bff;
        color: #fff;
        margin: 8px 6px;
        font-weight: bold;
        transition: 0.3s;
    }
    a.btn:hover {
        background: #0056b3;
        transform: translateY(-2px);
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
  <div class="container">
    <h1>Student Management</h1>
    <p>Add and view students</p>
    <a class="btn" href="add-student.jsp"> Add Student</a>
    <a class="btn" href="students"> View Students</a>
  </div>
</body>
</html>
