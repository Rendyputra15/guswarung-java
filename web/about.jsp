<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="models.Order, java.util.List, java.text.SimpleDateFormat" %>
<%@ page import="models.User" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    // Ambil object user dari session
    User user = (User) session.getAttribute("user");

    // Cek login
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Ambil data dari object user
    String userName = user.getName();
    String role = user.getRole();
%>
<%
    // Mendapatkan nama file atau servlet yang sedang diakses
    String currentPath = request.getRequestURI();
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About - GusWarung</title>
    <link rel="icon" href="${pageContext.request.contextPath}/img/logo/logo.png" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    
    <style>
        body { font-family: "Poppins", sans-serif; background-color: #ffffff; padding-top: 80px; }
        .navbar { background-color: #ffc107 !important; }
        .about-hero {
            background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)), 
                        url('${pageContext.request.contextPath}/img/restoran.jpeg') center/cover no-repeat;
            color: #fff; text-align: center; border-radius: 20px; padding: 80px 20px; margin: 20px auto; width: 90%;
        }
        .stats { display: flex; justify-content: center; gap: 50px; margin-top: 30px; flex-wrap: wrap; }
        .stat-item { text-align: center; }
        .stat-item .material-symbols-outlined { font-size: 48px; color: #ffc107; }
        .section-title { font-weight: 700; color: #5a2e00; text-align: center; margin-bottom: 10px; }
        .underline { width: 70px; height: 4px; background-color: #ffc107; margin: 0 auto 20px; border-radius: 2px; }
        
        /* Style Feedback Section */
        .feedback-card {
            background: #fff;
            border-radius: 20px;
            padding: 30px;
            border: 1px solid #eee;
            height: 100%;
            transition: 0.3s;
            position: relative;
        }
        .feedback-card:hover {
            box-shadow: 0 10px 30px rgba(255, 193, 7, 0.2);
            border-color: #ffc107;
            transform: translateY(-5px);
        }
        .quote-icon {
            font-size: 30px;
            color: #ffc107;
            opacity: 0.2;
            position: absolute;
            top: 20px;
            right: 20px;
        }
        .customer-img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #ffc107;
        }

        .contact-card { background: #fff; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); padding: 25px; text-align: center; height: 100%; transition: 0.3s; }
        .contact-card:hover { transform: translateY(-10px); }
        .contact-card span { font-size: 40px; color: #ffc107; }
        
        .nav-link.active {
            color: #fff !important;
            background-color: rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            padding: 8px 15px;
        }
    </style>
</head>
<body>
    <%
        // Inisialisasi variabel badge pesanan
        Integer newOrdersCount = (Integer) request.getAttribute("newOrdersCount");
        if (newOrdersCount == null) newOrdersCount = 0;
    %>

    <nav class="fixed-top navbar navbar-expand-lg shadow-lg">
        <div class="container">
            <a class="navbar-brand text-white fw-bold" href="home">
                <img src="${pageContext.request.contextPath}/img/logo/logo.png" width="40" height="40">
                GusWarung
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav align-items-center">
                    <li class="nav-item">
                        <a class="nav-link text-black <%= currentPath.contains("home") ? "active fw-bold border-bottom border-dark" : "" %>" href="home">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-black <%= currentPath.contains("sell") ? "active fw-bold border-bottom border-dark" : "" %>" href="sell">Penjualan</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-black <%= currentPath.contains("about") ? "active fw-bold border-bottom border-dark" : "" %>" href="about">About</a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle text-black d-flex align-items-center position-relative" href="#" role="button" data-bs-toggle="dropdown">
                            <c:choose>
                                <c:when test="${not empty user.avatar}">
                                    <img src="${pageContext.request.contextPath}/${user.avatar}" width="32" height="32" class="rounded-circle me-2 shadow-sm" style="object-fit: cover; border: 2px solid #fff;">
                                </c:when>
                                <c:otherwise>
                                    <i class="fas fa-user-circle fs-4 me-2"></i>
                                </c:otherwise>
                            </c:choose>
                            <span class="fw-bold"><%= userName %></span>
                            <% if (newOrdersCount > 0) { %>
                                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger"><%= newOrdersCount %></span>
                            <% } %>
                        </a>

                        <ul class="dropdown-menu dropdown-menu-end bg-warning shadow">
                            <li><span class="dropdown-item fw-bold text-black border-bottom">Halo, <%= userName %></span></li>
                            <li><a class="dropdown-item mt-2" href="profile.jsp">Akun Saya</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item text-danger" href="LogoutServlet">Keluar</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <section class="about-hero" data-aos="zoom-in">
        <h1>Tentang GusWarung</h1>
        <p>Warung makan tradisional dengan cita rasa istimewa</p>
        <div class="stats">
            <div class="stat-item">
                <span class="material-symbols-outlined">groups</span>
                <h4>100+</h4><p>Pelanggan</p>
            </div>
            <div class="stat-item">
                <span class="material-symbols-outlined">grade</span>
                <h4>5.0</h4><p>Rating</p>
            </div>
            <div class="stat-item">
                <span class="material-symbols-outlined">restaurant</span>
                <h4>20+</h4><p>Menu</p>
            </div>
        </div>
    </section>

    <section class="container py-5 text-center">
        <h2 class="section-title" data-aos="fade-down">Profil Video</h2>
        <div class="underline"></div>
        <div class="d-flex justify-content-center mt-4">
            <video controls muted loop style="width:80%; max-width:700px; border-radius:20px; box-shadow:0 10px 30px rgba(0,0,0,0.2);">
                <source src="${pageContext.request.contextPath}/video/video-gus-warung.mp4" type="video/mp4">
            </video>
        </div>
    </section>

    <section class="container py-5">
        <h2 class="section-title" data-aos="fade-down">Apa Kata Mereka?</h2>
        <div class="underline"></div>
        <p class="text-center text-muted mb-5">Ulasan jujur dari pelanggan setia GusWarung</p>

        <div class="row g-4">
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="100">
                <div class="feedback-card shadow-sm text-center text-md-start">
                    <i class="fas fa-quote-right quote-icon"></i>
                    <p class="text-secondary mb-4 italic">"Makanannya benar-benar terasa seperti masakan rumah. Sambalnya juara dan harganya sangat bersahabat!"</p>
                    <div class="d-flex align-items-center justify-content-center justify-content-md-start">
                        <img src="https://ui-avatars.com/api/?name=Budi+Santoso&background=ffc107&color=fff" class="customer-img me-3">
                        <div>
                            <h6 class="mb-0 fw-bold text-dark">Budi Santoso</h6>
                            <small class="text-warning"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i></small>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="200">
                <div class="feedback-card shadow-sm text-center text-md-start">
                    <i class="fas fa-quote-right quote-icon"></i>
                    <p class="text-secondary mb-4 italic">"Tempatnya bersih dan pelayanannya cepat. Menu favorit saya Nasi Ayam Bakar, bumbunya meresap sampai ke dalam."</p>
                    <div class="d-flex align-items-center justify-content-center justify-content-md-start">
                        <img src="https://ui-avatars.com/api/?name=Siti+Aminah&background=ffc107&color=fff" class="customer-img me-3">
                        <div>
                            <h6 class="mb-0 fw-bold text-dark">Siti Aminah</h6>
                            <small class="text-warning"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i></small>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="300">
                <div class="feedback-card shadow-sm text-center text-md-start">
                    <i class="fas fa-quote-right quote-icon"></i>
                    <p class="text-secondary mb-4 italic">"Sangat rekomended untuk makan siang bareng teman kantor. Porsinya pas dan menunya banyak pilihan."</p>
                    <div class="d-flex align-items-center justify-content-center justify-content-md-start">
                        <img src="https://ui-avatars.com/api/?name=Rendy+Wijaya&background=ffc107&color=fff" class="customer-img me-3">
                        <div>
                            <h6 class="mb-0 fw-bold text-dark">Rendy Wijaya</h6>
                            <small class="text-warning"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i></small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="container my-5">
        <div class="row g-4 justify-content-center">
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="100">
                <div class="contact-card">
                    <span class="material-symbols-outlined">location_on</span>
                    <h5 class="text-dark">Lokasi</h5>
                    <p class="text-muted">Jl. Raya Kendung No 70, Benowo, Surabaya</p>
                </div>
            </div>
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="200">
                <div class="contact-card">
                    <span class="material-symbols-outlined">call</span>
                    <h5 class="text-dark">WhatsApp</h5>
                    <p class="text-muted">+62 812 3456 7890</p>
                </div>
            </div>
        </div>
    </section>

    <footer class="text-center text-white">
        <div class="container">
            <p class="mb-0">&copy; 2026 GusWarung. Semua Hak Dilindungi.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>AOS.init({ duration: 1000, once: true });</script>
</body>
</html>