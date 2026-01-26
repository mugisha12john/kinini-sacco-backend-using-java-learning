<%@ page import="java.util.List" %>
<%@ page import="modal.Deposit" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%

    if (session == null || session.getAttribute("user") == null) {
%>
    <script type="text/javascript">
        alert('Dear client, please login to access Kinini Sacco dashboard');
        window.location.href = 'login.jsp';
    </script>
<%
        return;
    }

    // Get logged-in username
    String username = (String) session.getAttribute("user");
    String initials = "";
    if (username != null && !username.isEmpty()) {
        String[] parts = username.split(" ");
        for (String part : parts) {
            initials += part.charAt(0);
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit History | Kinini SACCO</title>
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-orange: #FF8C00;
            --sidebar-dark: #1e1e26;
            --bg-light: #f4f7f6;
            --white: #ffffff;
            --border: #ddd;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Kumbh Sans', sans-serif; }

        body { display: flex; background-color: var(--bg-light); height: 100vh; }

        /* SIDEBAR */
        .sidebar {
            width: 260px;
            background-color: var(--sidebar-dark);
            color: white;
            display: flex;
            flex-direction: column;
            padding: 30px 0;
            flex-shrink: 0;
        }
        .sidebar-logo { padding: 0 30px 40px; font-size: 22px; font-weight: 700; }
        .sidebar-logo span { color: var(--primary-orange); }
        .nav-menu { list-style: none; flex-grow: 1; }
        .nav-item { padding: 15px 30px; display: flex; align-items: center; text-decoration: none; color: #b0b0b0; transition: 0.3s; }
        .nav-item:hover, .nav-item.active { background-color: rgba(255, 140, 0, 0.1); color: var(--primary-orange); border-left: 4px solid var(--primary-orange); }

        /* MAIN CONTENT */
        .main-content { flex-grow: 1; overflow-y: auto; display: flex; flex-direction: column; }
        .top-nav { background: var(--white); height: 70px; display: flex; align-items: center; justify-content: flex-end; padding: 0 40px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .user-profile { display: flex; align-items: center; gap: 12px; font-weight: 600; }
        .user-avatar { width: 40px; height: 40px; background: var(--primary-orange); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 18px; }

        /* DEPOSIT HISTORY TABLE */
        .content-wrapper { padding: 40px; display: flex; justify-content: center; }
        .table-container { width: 100%; max-width: 900px; background: var(--white); padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; border: 1px solid var(--border); text-align: center; font-size: 14px; }
        th { background-color: #f4f4f4; font-weight: 600; }
        .PENDING { color: orange; font-weight: 600; }
        .APPROVED { color: green; font-weight: 600; }
        .REJECTED { color: red; font-weight: 600; }
         .logout { margin-top: auto; color: #ff4d4d; }
    </style>
</head>
<body>

<aside class="sidebar">
    <div class="sidebar-logo">Kinini<span>SACCO</span></div>
    <ul class="nav-menu">
        <li><a href="dashboard.jsp" class="nav-item">Dashboard</a></li>
        <li><a href="deposit.jsp" class="nav-item">Deposit</a></li>
        <li><a href="#" class="nav-item">Loan Request</a></li>
        <li><a href="#" class="nav-item">My Account</a></li>
        <li><a href="#" class="nav-item">Transaction History</a></li>
        <li><a href="view_deposit" class="nav-item active">Deposit History</a></li>
        <li><a href="<%= request.getContextPath() %>/logout" class="nav-item logout">Logout</a></li>
    </ul>
</aside>

<div class="main-content">
        <header class="top-nav">
            <div class="user-profile">
                <span>Welcome, <strong><%= username %></strong></span>
                <div class="user-avatar"><%= initials.toUpperCase() %></div>
            </div>
        </header>

    <main class="content-wrapper">
        <div class="table-container">
            <h2>Deposit History</h2>
            <table>
                <tr>
                    <th>Date</th>
                    <th>Amount</th>
                    <th>Method</th>
                    <th>Reference</th>
                    <th>Proof</th>
                    <th>Status</th>
                </tr>
            <%
                List<Deposit> deposits = (List<Deposit>) request.getAttribute("deposits");
                if (deposits != null && !deposits.isEmpty()) {
                    for (Deposit d : deposits) {
            %>
                <tr>
                    <td><%= d.getCreatedAt() %></td>
                    <td><%= d.getAmount() %></td>
                    <td><%= d.getMethod() %></td>
                    <td><%= d.getReference() %></td>
                    <td><a href="uploads/<%= d.getProof() %>" target="_blank">View</a></td>
                    <td class="<%= d.getStatus() %>"><%= d.getStatus() %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="6">No deposits found.</td>
                </tr>
            <%
                }
            %>
            </table>
        </div>
    </main>
</div>

</body>
</html>
