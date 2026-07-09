<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="id">

    <head>
        <meta charset="UTF-8">
        <title>Detail Pesanan #${order.id} - Admin GusWarung</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
        <style>
            .card {
                border-radius: 15px;
            }
            .bg-warning {
                background-color: #ffc107 !important;
            }
            .text-primary {
                color: #8bc34a !important;
            } /* Hijau khas GusWarung */
        </style>
    </head>

    <body class="bg-light">
        <div class="container my-5">
            <div class=mb-2">
                <h1 class="mb-4 text-warning">Detail Pesanan #${order.id}</h1>
                <a href="AdminOrderServlet?action=index" class="btn btn-outline-secondary mb-3">
                    <i class="fas fa-arrow-left me-2"></i> Kembali ke Daftar Pesanan
                </a>
            </div>
            <hr>

            <%-- Tampilkan Pesan Sukses --%>
            <c:if test="${not empty sessionScope.success}">
                <div class="alert alert-success alert-dismissible fade show border-0 shadow-sm">
                    <i class="fas fa-check-circle me-2"></i> ${sessionScope.success}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% session.removeAttribute("success");%>
            </c:if>

            <div class="row">
                <%-- KOLOM KIRI: Detail Pelanggan & Item --%>
                <div class="col-lg-7">
                    <div class="card shadow-sm mb-4 border-0">
                        <div class="card-header bg-warning text-dark fw-bold">
                            <i class="fas fa-user me-2"></i> Detail Pelanggan & Status
                        </div>
                        <div class="card-body">
                            <div class="row mb-2">
                                <div class="col-4 text-muted">Nama</div>
                                <div class="col-8 fw-bold">${order.customerName}</div>
                            </div>
                            <div class="row mb-2">
                                <div class="col-4 text-muted">Telepon</div>
                                <div class="col-8">${order.customerPhone}</div>
                            </div>
                            <div class="row mb-2">
                                <div class="col-4 text-muted">Alamat</div>
                                <div class="col-8">${not empty order.customerAddress ? order.customerAddress : '-'}</div>
                            </div>
                            <div class="row mb-2">
                                <div class="col-4 text-muted">Waktu Pesan</div>
                                <div class="col-8"><fmt:formatDate value="${order.createdAt}" pattern="dd MMMM yyyy, HH:mm"/></div>
                            </div>
                            <div class="row mb-2">
                                <div class="col-4 text-muted">Catatan</div>
                                <div class="col-8 text-danger italic">"${not empty order.notes ? order.notes : '-'}"</div>
                            </div>

                            <h5 class="mt-4 fw-bold border-top pt-3">Update Status Pesanan</h5>
                            <%-- PERBAIKAN: Gunakan button type="submit" untuk mengirim form POST --%>
                            <form action="${pageContext.request.contextPath}/admin/orders" method="POST" class="d-flex gap-2 mt-2">
                                <input type="hidden" name="id" value="${order.id}">
                                <select name="status" class="form-select border-warning">
                                    <option value="Menunggu Pembayaran" ${order.status == 'Menunggu Pembayaran' ? 'selected' : ''}>Menunggu Pembayaran</option>
                                    <option value="Menunggu Konfirmasi Admin" ${order.status == 'Menunggu Konfirmasi Admin' ? 'selected' : ''}>Menunggu Konfirmasi Admin</option>
                                    <option value="Diproses" ${order.status == 'Diproses' ? 'selected' : ''}>Diproses</option>
                                    <option value="Selesai" ${order.status == 'Selesai' ? 'selected' : ''}>Selesai / Lunas</option>
                                    <option value="Dibatalkan" ${order.status == 'Dibatalkan' ? 'selected' : ''}>Dibatalkan</option>
                                </select>
                                <button type="submit" class="btn btn-warning fw-bold px-4">Update</button>
                            </form>
                        </div>
                    </div>

                    <div class="card shadow-sm border-0">
                        <div class="card-header bg-dark text-white fw-bold">
                            <i class="fas fa-utensils me-2"></i> Item Pesanan
                        </div>
                        <ul class="list-group list-group-flush">
                            <c:forEach var="item" items="${order.details}">
                                <li class="list-group-item d-flex justify-content-between align-items-center py-3">
                                    <div>
                                        <strong class="text-dark">${item.productName}</strong>
                                        <br>
                                        <small class="text-muted">${item.quantity} x Rp <fmt:formatNumber value="${item.pricePerUnit}" pattern="#,###"/></small>
                                    </div>
                                    <span class="fw-bold text-dark">Rp <fmt:formatNumber value="${item.totalPrice}" pattern="#,###"/></span>
                                </li>
                            </c:forEach>
                        </ul>
                    </div>
                </div>

                <%-- KOLOM KANAN: Ringkasan & Bukti Bayar --%>
                <div class="col-lg-5">
                    <div class="card bg-white shadow-sm p-4 border-0 mb-4 text-dark">
                        <h5 class="fw-bold mb-4 text-center text-warning border-bottom pb-2">RINGKASAN PEMBAYARAN</h5>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Subtotal</span>
                            <span>Rp <fmt:formatNumber value="${order.subtotal}" pattern="#,###"/></span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Ongkir</span>
                            <span>Rp <fmt:formatNumber value="${order.shippingFee}" pattern="#,###"/></span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">PPN (10%)</span>
                            <span>Rp <fmt:formatNumber value="${order.ppnAmount}" pattern="#,###"/></span>
                        </div>
                        <hr>
                        <div class="d-flex justify-content-between fw-bold fs-4">
                            <span>TOTAL</span>
                            <span class="text-success">Rp <fmt:formatNumber value="${order.totalAmount}" pattern="#,###"/></span>
                        </div>

                        <h5 class="mt-5 fw-bold border-top pt-3">
                            <i class="fas fa-receipt me-2"></i>Bukti Bayar (${order.paymentMethod})
                        </h5>
                        <c:choose>
                            <c:when test="${order.paymentMethod != 'cash' && not empty order.paymentProofPath}">
                                <div class="mt-3 text-center bg-light p-3 rounded">
                                    <a href="${pageContext.request.contextPath}/${order.paymentProofPath}" target="_blank">
                                        <img src="${pageContext.request.contextPath}/${order.paymentProofPath}" 
                                             alt="Bukti Pembayaran" class="img-fluid rounded shadow-sm mb-2" style="max-height: 400px; border: 3px solid white;">
                                    </a>
                                    <p class="text-muted small mb-0"><i class="fas fa-search-plus me-1"></i> Klik untuk memperbesar</p>
                                </div>
                            </c:when>
                            <c:when test="${order.paymentMethod == 'cash'}">
                                <div class="alert alert-info mt-3 border-0">
                                    <i class="fas fa-money-bill-wave me-2"></i> <strong>Tunai (Cash):</strong> Pembayaran dilakukan langsung saat pesanan tiba.
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="alert alert-warning mt-3 border-0">
                                    <i class="fas fa-info-circle me-2"></i> Pelanggan belum mengunggah bukti pembayaran.
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>