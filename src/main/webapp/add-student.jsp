<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Student</title>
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
        padding: 30px 40px;
        border-radius: 11px;
        box-shadow: 0px 6px 20px rgba(0,0,0,0.15);
        text-align: center;
        width: 350px;
        animation: fadeIn 0.6s ease-in-out;
    }
    h2 {
        margin-bottom: 20px;
        color: #333;
    }
    input {
        width: 100%;
        margin: 10px 0;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
        outline: none;
        transition: 0.3s;
    }
    input:focus {
        border-color: #007BFF;
        box-shadow: 0 0 6px rgba(0,123,255,0.4);
    }
    input[type="submit"] {
        background: #007BFF;
        color: white;
        border: none;
        cursor: pointer;
        font-size: 16px;
        font-weight: bold;
        transition: 0.3s;
    }
    input[type="submit"]:hover {
        background: #0056b3;
    }
    a {
        display: inline-block;
        margin-top: 15px;
        text-decoration: none;
        color: #007BFF;
        font-weight: bold;
        transition: 0.3s;
    }
    a:hover {
        color: #0056b3;
        text-decoration: underline;
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
    <div class="container">
        <h2> Add New Student</h2>
        <form action="students" method="post">
            <input type="number" name="rollNo" placeholder="Enter Roll No" min="1" required><br>
            <input type="text" name="name" placeholder="Enter Name" required><br>
            <input type="text" name="className" placeholder="Enter Class" required><br>
            <input type="submit" value="Add Student">
        </form>
        <a href="students"> View All Students</a>
    </div>
</body>
</html>
