<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Student - Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f7f6; }
        .update-card { 
            margin-top: 50px;
            border: none; 
            border-radius: 15px; 
            box-shadow: 0 4px 20px rgba(0,0,0,0.1); 
        }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card update-card p-4">
                <h3 class="text-center text-primary mb-4">Edit Student Profile</h3>
                
                <form action="updaterecords" method="post">
                    
                    <input type="hidden" name="id" value="${studentEntity.id}">

                    <div class="mb-3">
                        <label class="form-label fw-bold">Email Address</label>
                        <input type="email" name="emailId" class="form-control" 
                               value="${studentEntity.emailId}" required>
                        <div class="form-text">We'll never share your email with anyone else.</div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Grade</label>
                        <input type="text" name="grade" class="form-control" 
                               value="${studentEntity.grade}" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Password</label>
                        <input type="password" name="password" class="form-control" 
                               value="${studentEntity.password}" required>
                    </div>

                    <div class="d-grid gap-2 mt-4">
                        <button type="submit" class="btn btn-primary btn-lg">Save Changes</button>
                        <a href="allrecords" class="btn btn-outline-secondary">Cancel and Go Back</a>
                    </div>
                    
                </form>
            </div>
            
            <p class="text-center mt-3 text-muted small">
                Editing Record ID: <strong>${studentEntity.id}</strong>
            </p>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>