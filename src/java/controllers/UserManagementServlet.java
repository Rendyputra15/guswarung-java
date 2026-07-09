package controllers;

import config.Koneksi;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UserManagementServlet")
public class UserManagementServlet extends HttpServlet {

    // Menangani aksi Link (GET) seperti List, Edit, dan Delete
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String id = request.getParameter("id");
        if (action == null) action = "list";

        try (Connection conn = Koneksi.configDB()) {
            switch (action) {
                case "delete":
                    hapusUser(conn, id, response);
                    break;
                case "edit":
                    tampilkanFormEdit(conn, id, request, response);
                    break;
                case "list":
                default:
                    tampilkanSemuaUser(conn, request, response);
                    break;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Koneksi database bermasalah.");
        }
    }

    // Menangani aksi Form (POST) untuk Update data
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("update".equals(action)) {
            String id = request.getParameter("id");
            String name = request.getParameter("name");
            String email = request.getParameter("email");

            try (Connection conn = Koneksi.configDB()) {
                String sql = "UPDATE users SET name = ?, email = ? WHERE id = ?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setInt(3, Integer.parseInt(id));
                    ps.executeUpdate();
                }
                response.sendRedirect("UserManagementServlet?action=list");
            } catch (SQLException e) {
                e.printStackTrace();
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Gagal memperbarui data.");
            }
        }
    }

    // --- Method Pembantu (Helper Methods) ---

    private void tampilkanSemuaUser(Connection conn, HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        // Mengambil data berdasarkan role 'customer' dan 'driver'
        request.setAttribute("customerList", getListByRole(conn, "customer"));
        request.setAttribute("driverList", getListByRole(conn, "driver"));
        request.getRequestDispatcher("admin/kelola_user.jsp").forward(request, response);
    }

    private List<String[]> getListByRole(Connection conn, String role) throws SQLException {
        List<String[]> list = new ArrayList<>();
        String sql = "SELECT id, name, email FROM users WHERE role = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, role);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new String[]{
                    rs.getString("id"),
                    rs.getString("name"),
                    rs.getString("email")
                });
            }
        }
        return list;
    }

    private void hapusUser(Connection conn, String id, HttpServletResponse response) 
            throws SQLException, IOException {
        if (id != null) {
            String sql = "DELETE FROM users WHERE id = ?";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, Integer.parseInt(id));
                ps.executeUpdate();
            }
        }
        response.sendRedirect("UserManagementServlet?action=list");
    }

    private void tampilkanFormEdit(Connection conn, String id, HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        String sql = "SELECT id, name, email, role FROM users WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, Integer.parseInt(id));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                // Mengirim data user ke JSP dalam bentuk Map agar mudah diakses
                Map<String, String> userData = new HashMap<>();
                userData.put("id", rs.getString("id"));
                userData.put("name", rs.getString("name"));
                userData.put("email", rs.getString("email"));
                userData.put("role", rs.getString("role"));
                
                request.setAttribute("userData", userData);
                request.getRequestDispatcher("admin/edit_user.jsp").forward(request, response);
            }
        }
    }
}