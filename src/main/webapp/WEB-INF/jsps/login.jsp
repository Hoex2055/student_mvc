<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Student Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f4f7f6; height: 100vh; display: flex; align-items: center; }
        .login-card { border: none; border-radius: 20px; box-shadow: 0 4px 25px rgba(0,0,0,0.1); }
    </style>
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <div class="card login-card p-4">
                <h3 class="text-center mb-4">Student Login</h3>
                <form action="login" method="post">
                    <div class="mb-3">
                        <input type="email" name="emailId" class="form-control form-control-lg" placeholder="Email Address" required>
                    </div>
                    <div class="mb-3">
                        <input type="password" name="password" class="form-control form-control-lg" placeholder="Password" required>
                    </div>
                    <button type="submit" class="btn btn-dark w-100 btn-lg">Login</button>
                </form>
                <p class="text-danger mt-3 text-center">${msg}</p>
                <hr>
                <div class="text-center">
                    <a href="register" class="btn btn-outline-secondary btn-sm">New Student? Register</a>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>