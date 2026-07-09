package controllers;

import models.Order;
import models.OrderDAO;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

// Pastikan urlPatterns ini yang dipanggil di JSP
@WebServlet(name = "AdminOrderServlet", urlPatterns = {"/admin/orders"})
public class AdminOrderServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        OrderDAO dao = new OrderDAO();

        try {
            if ("show".equals(action)) {
                String idParam = request.getParameter("id");
                if (idParam != null) {
                    int id = Integer.parseInt(idParam);
                    Order order = dao.getOrderById(id);
                    request.setAttribute("order", order);
                    // Pastikan file show.jsp ada di /Web Pages/admin/orders/show.jsp
                    request.getRequestDispatcher("/admin/orders/show.jsp").forward(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/orders");
                }
            } else {
                // Default: Tampilkan semua order
                List<Order> list = dao.getAllOrders();
                request.setAttribute("orders", list);
                // Menuju ke index.jsp di folder admin/orders
                request.getRequestDispatcher("/admin/orders/index.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Terjadi kesalahan pada server.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");
            
            OrderDAO dao = new OrderDAO();
            if (dao.updateStatus(id, status)) {
                request.getSession().setAttribute("success", "Status pesanan #" + id + " berhasil diperbarui!");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        // Redirect kembali ke list utama setelah update status
        response.sendRedirect(request.getContextPath() + "/admin/orders");
    }
}