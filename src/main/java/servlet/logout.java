package servlet;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/logout")
public class logout extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get the current session, if exists
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate(); // destroy session
        }

        // Redirect to login page with popup message
        out.println("<script type=\"text/javascript\">");
        out.println("alert('You have successfully logged out!');");
        out.println("window.location.href = 'login.jsp';");
        out.println("</script>");
    }

    // Optional: handle POST requests too
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
