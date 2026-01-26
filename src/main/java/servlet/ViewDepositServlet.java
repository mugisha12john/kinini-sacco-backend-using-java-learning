package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import modal.Deposit;
import util.DBConnection;

@WebServlet("/view_deposit")
public class ViewDepositServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        long clientId = Long.parseLong(session.getAttribute("userid").toString());
        List<Deposit> deposits = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT amount, method, reference, proof, status, deposit_date "
                    + "FROM deposits WHERE client_id = ? ORDER BY deposit_date DESC";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setLong(1, clientId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Deposit d = new Deposit();
                d.setAmount(rs.getDouble("amount"));
                d.setMethod(rs.getString("method"));
                d.setReference(rs.getString("reference"));
                d.setProof(rs.getString("proof"));
                d.setStatus(rs.getString("status"));
                d.setCreatedAt(rs.getTimestamp("deposit_date"));
                deposits.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("deposits", deposits);
        request.getRequestDispatcher("view_deposit.jsp").forward(request, response);
    }
}
