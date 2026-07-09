<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Kelola Customer & Driver - GusWarung</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            body {
                background-color: #f4f7f6;
                font-family: 'Poppins', sans-serif;
            }
            .card {
                border-radius: 15px;
                border: none;
                margin-bottom: 30px;
            }
            /* Batasi tinggi tabel agar tidak terlalu panjang */
            .table-container {
                max-height: 450px;
                overflow-y: auto;
            }
            .table thead {
                position: sticky;
                top: 0;
                background-color: #fff;
                z-index: 1;
                box-shadow: 0 2px 2px -1px rgba(0,0,0,0.1);
            }
        </style>
    </head>
    <body>
        <div class="container-fluid px-5 mt-5"> 
            <div class="mb-4">
                <h2 class="fw-bold mb-2">Manajemen User</h2>
                <a href="${pageContext.request.contextPath}/admin/dashboard.jsp" class="btn btn-outline-secondary shadow-sm" style="border-radius: 10px;">
                    <i class="fas fa-arrow-left me-2"></i> Kembali ke Dashboard
                </a>
            </div>

            <div class="row">
                <div class="col-md-6">
                    <div class="card shadow-sm">
                        <div class="card-header bg-primary text-white py-3">
                            <h5 class="mb-0"><i class="fas fa-user-tag me-2"></i> Daftar Customer</h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-container">
                                <table class="table table-hover mb-0">
                                    <thead>
                                        <tr>
                                            <th class="ps-4">ID</th>
                                            <th>Nama</th>
                                            <th>Email</th>
                                            <th class="text-center">Aksi</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="u" items="${customerList}">
                                            <tr>
                                                <td class="ps-4 text-muted">${u[0]}</td>
                                                <td class="fw-bold">${u[1]}</td>
                                                <td>${u[2]}</td>
                                                <td class="text-center">
                                                    <a href="UserManagementServlet?action=edit&id=${u[0]}" class="btn btn-primary btn-sm rounded-pill px-3"><i class="fas fa-edit"></i></a>
                                                    <a href="javascript:void(0)" onclick="confirmDelete('${u[0]}', '${u[1]}')" class="btn btn-danger btn-sm rounded-pill px-3"><i class="fas fa-trash"></i></a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty customerList}">
                                            <tr><td colspan="4" class="text-center py-4 text-muted">Tidak ada data customer.</td></tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="card shadow-sm">
                        <div class="card-header bg-success text-white py-3">
                            <h5 class="mb-0"><i class="fas fa-truck me-2"></i> Daftar Driver</h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-container">
                                <table class="table table-hover mb-0">
                                    <thead>
                                        <tr>
                                            <th class="ps-4">ID</th>
                                            <th>Nama</th>
                                            <th>Email</th>
                                            <th class="text-center">Aksi</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="d" items="${driverList}">
                                            <tr>
                                                <td class="ps-4 text-muted">${d[0]}</td>
                                                <td class="fw-bold">${d[1]}</td>
                                                <td>${d[2]}</td>
                                                <td class="text-center">
                                                    <a href="UserManagementServlet?action=edit&id=${d[0]}" class="btn btn-primary btn-sm rounded-pill px-3"><i class="fas fa-edit"></i></a>
                                                    <a href="javascript:void(0)" onclick="confirmDelete('${d[0]}', '${d[1]}')" class="btn btn-danger btn-sm rounded-pill px-3"><i class="fas fa-trash"></i></a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty driverList}">
                                            <tr><td colspan="4" class="text-center py-4 text-muted">Tidak ada data driver.</td></tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div> 
        </div>

        <script>
            function confirmDelete(id, name) {
                if (confirm("Hapus data " + name + " (ID: " + id + ")? Tindakan ini tidak dapat dibatalkan.")) {
                    window.location.href = "UserManagementServlet?action=delete&id=" + id;
                }
            }
        </script>
    </body>
</html>