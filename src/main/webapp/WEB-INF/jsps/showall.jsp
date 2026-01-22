<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .table-container { margin-top: 50px; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .table thead { background-color: #212529; color: white; }
        .btn-action { min-width: 80px; }
    </style>
</head>
<body>

<div class="container">
    <div class="table-container">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="text-dark fw-bold">Student Records</h2>
            <a href="register" class="btn btn-success text-white px-4">+ Add New Student</a>
        </div>

        <table class="table table-hover align-middle">
            <thead>
                <tr>
                    <th class="text-center">Database ID</th>
                    <th>Email Address</th>
                    <th class="text-center">Grade</th>
                    <th class="text-center">Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="s" items="${listOfStudents}">
                    <tr>
                        <td class="text-center fw-bold text-muted">${s.id}</td>
                        <td>${s.emailId}</td>
                        <td class="text-center">
                            <span class="badge rounded-pill bg-primary px-3 py-2">${s.grade}</span>
                        </td>
                        <td class="text-center">
                            <div class="d-flex justify-content-center gap-2">
                                <a href="updaterecords?studentId=${s.id}" 
                                   class="btn btn-outline-info btn-sm btn-action">Edit</a>
                                
                                <a href="deleterecord?studentId=${s.id}" 
                                   class="btn btn-outline-danger btn-sm btn-action"
                                   onclick="return confirm('Are you sure you want to delete this record?')">
                                   Delete
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <div class="mt-4">
            <a href="login" class="text-decoration-none text-muted">← Back to Login</a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>