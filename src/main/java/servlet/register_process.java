package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register_process")
public class register_process extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database credentials
    private String dbURL = "jdbc:mysql://localhost:3306/kinini_sacco";
    private String dbUser = "root"; // default XAMPP user
    private String dbPass = "";     // default XAMPP password is empty

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get data from form
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String telephone = request.getParameter("telephone");
        String password = request.getParameter("password");

        // Response type
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);

            // Insert query
            String sql = "INSERT INTO clients (username, email, password, telephone) VALUES (?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, username);
            pst.setString(2, email);
            pst.setString(3, password); // For production, hash this!
            pst.setString(4, telephone);

            int row = pst.executeUpdate();

            if (row > 0) {
                // Successful registration
                out.println("<script type=\"text/javascript\">");
                out.println("alert('Your Kinini Sacco account is created successfully');");
                out.println("window.location.href = 'login.jsp';");
                out.println("</script>");
            } else {
                out.println("<script type=\"text/javascript\">");
                out.println("alert('Registration failed! Please try again.');");
                out.println("window.location.href = 'register.jsp';");
                out.println("</script>");
            }

            con.close();

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            out.println("<script type=\"text/javascript\">");
            out.println("alert('Error: " + e.getMessage() + "');");
            out.println("window.location.href = 'register.jsp';");
            out.println("</script>");
        }
    }
}
