<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Pengguna - GusWarung</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body { background-color: #f4f7f6; font-family: 'Poppins', sans-serif; }
        .edit-card { max-width: 500px; margin: 80px auto; border-radius: 20px; border: none; }
    </style>
</head>
<body>
    <div class="container">
        <div class="card edit-card shadow-sm p-4">
            <h4 class="fw-bold mb-4 text-center">Edit Data Pengguna</h4>
            
            <form action="${pageContext.request.contextPath}/UserManagementServlet" method="POST">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="${userData.id}">

                <div class="mb-3">
                    <label class="form-label small fw-bold">Nama Lengkap</label>
                    <input type="text" name="name" class="form-control" value="${userData.name}" required style="border-radius: 10px;">
                </div>

                <div class="mb-3">
                    <label class="form-label small fw-bold">Email</label>
                    <input type="email" name="email" class="form-control" value="${userData.email}" required style="border-radius: 10px;">
                </div>

                <div class="mb-4">
                    <label class="form-label small fw-bold">Role (Hanya Baca)</label>
                    <input type="text" class="form-control bg-light" value="${userData.role}" readonly style="border-radius: 10px;">
                </div>

                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-primary fw-bold py-2" style="border-radius: 10px;">Simpan Perubahan</button>
                    <a href="UserManagementServlet?action=list" class="btn btn-light py-2" style="border-radius: 10px;">Batal</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>