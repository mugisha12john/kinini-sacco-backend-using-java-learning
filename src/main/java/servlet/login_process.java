package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login_process")
public class login_process extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database credentials
    private String dbURL = "jdbc:mysql://localhost:3306/kinini_sacco";
    private String dbUser = "root";
    private String dbPass = "";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);

            // Check if user exists
            String sql = "SELECT * FROM clients WHERE email = ? AND password = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, email);
            pst.setString(2, password); // In production, compare hashed passwords!

            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // Successful login
                HttpSession session = request.getSession();
                session.setAttribute("user", rs.getString("username")); // store username in session
                session.setAttribute("userid", rs.getString("id"));
                out.println("<script type=\"text/javascript\">");
                out.println("alert('Login successful! Welcome " + rs.getString("username") + "');");
                out.println("window.location.href = 'dashboard.jsp';");
                out.println("</script>");
            } else {
                // Login failed
                out.println("<script type=\"text/javascript\">");
                out.println("alert('Invalid email or password. Please try again.');");
                out.println("window.location.href = 'login.jsp';");
                out.println("</script>");
            }

            con.close();

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            out.println("<script type=\"text/javascript\">");
            out.println("alert('Error: " + e.getMessage() + "');");
            out.println("window.location.href = 'login.jsp';");
            out.println("</script>");
        }
    }
}
