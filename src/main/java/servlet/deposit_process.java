package servlet;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import util.DBConnection;

@WebServlet("/deposit_process")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,      // 1 MB
        maxFileSize = 5 * 1024 * 1024,         // 5 MB
        maxRequestSize = 6 * 1024 * 1024       // 6 MB
)
public class deposit_process extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // SAFE session value handling
        long clientId = Long.parseLong(session.getAttribute("userid").toString());

        double amount = Double.parseDouble(request.getParameter("amount"));
        String method = request.getParameter("method");
        String reference = request.getParameter("reference");
        Part proofPart = request.getPart("proof");

        if (amount <= 0) {
            response.sendRedirect("deposit.jsp?error=invalid_amount");
            return;
        }

        // Validate file
        if (proofPart == null || proofPart.getSize() == 0) {
            response.sendRedirect("deposit.jsp?error=no_file");
            return;
        }

        if (proofPart.getSize() > 5 * 1024 * 1024) {
            response.sendRedirect("deposit.jsp?error=file_too_large");
            return;
        }

        String contentType = proofPart.getContentType();
        if (!"application/pdf".equals(contentType) &&
                !"image/jpeg".equals(contentType) &&
                !"image/png".equals(contentType)) {

            response.sendRedirect("deposit.jsp?error=invalid_file_type");
            return;
        }

        // Save file
        String uploadPath = getServletContext().getRealPath("/uploads");
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String fileName = System.currentTimeMillis() + "_" + proofPart.getSubmittedFileName();
        String filePath = uploadPath + File.separator + fileName;
        proofPart.write(filePath);

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            String sql = "INSERT INTO deposits (client_id, amount, method, reference, proof, status) "
                    + "VALUES (?, ?, ?, ?, ?, 'PENDING')";

            ps = conn.prepareStatement(sql);
            ps.setLong(1, clientId);
            ps.setDouble(2, amount);
            ps.setString(3, method);
            ps.setString(4, reference);
            ps.setString(5, fileName);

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
