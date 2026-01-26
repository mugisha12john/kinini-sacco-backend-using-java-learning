package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import util.DBConnection;

@WebServlet("/deposit_process")
public class deposit_process extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        long clientId = (long) session.getAttribute("userid");

        double amount = Double.parseDouble(request.getParameter("amount"));
        String method = request.getParameter("method");
        String reference = request.getParameter("reference");

        if (amount <= 0) {
            response.sendRedirect("deposit.jsp?error=invalid_amount");
            return;
        }
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            String sql = "INSERT INTO deposits (client_id, amount, method, reference, status) "
                    + "VALUES (?, ?, ?, ?, 'PENDING')";

            ps = conn.prepareStatement(sql);
            ps.setLong(1, clientId);
            ps.setDouble(2, amount);
            ps.setString(3, method);
            ps.setString(4, reference);

            ps.executeUpdate();

            conn.commit();

            response.sendRedirect("deposit.jsp?success=true");

        } catch (Exception e) {
            try {
                if (conn != null) conn.rollback();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
            response.sendRedirect("deposit.jsp?error=failed");

        } finally {
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
