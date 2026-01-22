<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow p-5 text-center">
        <h1 class="display-4 text-primary">Welcome Back!</h1>
        <p class="lead">Logged in as: <strong>${studentEntity.emailId}</strong></p>
        <div class="row justify-content-center my-4">
            <div class="col-md-3 bg-white border p-3 rounded">
                <small class="text-muted">CURRENT GRADE</small>
                <h2 class="m-0">${studentEntity.grade}</h2>
            </div>
        </div>
        <div>
            <a href="allrecords" class="btn btn-secondary me-2">All Students</a>
            <a href="updaterecords?studentId=${studentEntity.id}" class="btn btn-warning">Edit Profile</a>
            <a href="login" class="btn btn-danger ms-2">Logout</a>
        </div>
    </div>
</div>
</body>
</html>