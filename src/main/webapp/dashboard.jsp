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
    <title>Dashboard | Kinini SACCO</title>
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-orange: #FF8C00;
            --sidebar-dark: #1e1e26;
            --bg-light: #f4f7f6;
            --white: #ffffff;
            --text-muted: #888;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Kumbh Sans', sans-serif; }
        body { display: flex; background-color: var(--bg-light); height: 100vh; }

        /* SIDEBAR */
        .sidebar { width: 260px; background-color: var(--sidebar-dark); color: white; display: flex; flex-direction: column; padding: 30px 0; transition: all 0.3s; }
        .sidebar-logo { padding: 0 30px 40px; font-size: 22px; font-weight: 700; }
        .sidebar-logo span { color: var(--primary-orange); }
        .nav-menu { list-style: none; flex-grow: 1; }
        .nav-item { padding: 15px 30px; display: flex; align-items: center; text-decoration: none; color: #b0b0b0; transition: 0.3s; font-weight: 500; }
        .nav-item:hover, .nav-item.active { background-color: rgba(255, 140, 0, 0.1); color: var(--primary-orange); border-left: 4px solid var(--primary-orange); }
        .logout { margin-top: auto; color: #ff4d4d; }

        /* MAIN CONTENT AREA */
        .main-content { flex-grow: 1; overflow-y: auto; display: flex; flex-direction: column; }

        /* TOP NAVIGATION */
        .top-nav { background: var(--white); height: 70px; display: flex; align-items: center; justify-content: flex-end; padding: 0 40px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .user-profile { display: flex; align-items: center; gap: 12px; font-weight: 600; }
        .user-avatar { width: 40px; height: 40px; background: var(--primary-orange); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 18px; }

        /* DASHBOARD CONTENT */
        .dashboard-wrapper { padding: 40px; }
        .welcome-msg h2 { font-size: 24px; margin-bottom: 5px; }
        .welcome-msg p { color: var(--text-muted); margin-bottom: 30px; }

        /* STATS CARDS */
        .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 25px; margin-bottom: 40px; }
        .stat-card { background: var(--white); padding: 25px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.03); }
        .stat-card h4 { color: var(--text-muted); font-size: 14px; text-transform: uppercase; margin-bottom: 10px; }
        .stat-card .value { font-size: 28px; font-weight: 700; color: var(--sidebar-dark); }
        .stat-card .trend { font-size: 13px; margin-top: 10px; color: #27ae60; }

        /* TABLE AREA */
        .recent-history { background: var(--white); padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.03); }
        .recent-history h3 { margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        table th { text-align: left; padding: 12px; border-bottom: 2px solid var(--bg-light); color: var(--text-muted); }
        table td { padding: 15px 12px; border-bottom: 1px solid var(--bg-light); }
        .status-pill { padding: 5px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .status-completed { background: #e8f5e9; color: #2e7d32; }
        .status-pending { background: #fff3e0; color: #ef6c00; }
    </style>
</head>
<body>

    <aside class="sidebar">
        <div class="sidebar-logo">Kinini<span>SACCO</span></div>
        <ul class="nav-menu">
            <li><a href="dashboard.jsp" class="nav-item active">Dashboard</a></li>
            <li><a href="deposit.jsp" class="nav-item">Deposit</a></li>
            <li><a href="#" class="nav-item">Loan Request</a></li>
            <li><a href="#" class="nav-item">My Account</a></li>
            <li><a href="#" class="nav-item">Transaction History</a></li>
            <li><a href="view_deposit" class="nav-item">Deposit History</a></li>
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

        <main class="dashboard-wrapper">
            <div class="welcome-msg">
                <h2>Member Overview</h2>
                <p>Track your savings and loan status in real-time.</p>
            </div>

            <div class="stats-grid">
                <div class="stat-card">
                    <h4>Total Savings</h4>
                    <div class="value">RWF 1,250,000</div>
                    <div class="trend">+5% from last month</div>
                </div>
                <div class="stat-card">
                    <h4>Active Loans</h4>
                    <div class="value">RWF 450,000</div>
                    <div class="trend" style="color: #e74c3c;">Next payment: 25th Jan</div>
                </div>
                <div class="stat-card">
                    <h4>Available Balance</h4>
                    <div class="value">RWF 800,000</div>
                    <div class="trend">Ready for withdrawal</div>
                </div>
            </div>

            <div class="recent-history">
                <h3>Recent Activity</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Description</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Jan 12, 2026</td>
                            <td>Monthly Savings Deposit</td>
                            <td>+50,000 RWF</td>
                            <td><span class="status-pill status-completed">Completed</span></td>
                        </tr>
                        <tr>
                            <td>Jan 05, 2026</td>
                            <td>Loan Interest Payment</td>
                            <td>-12,000 RWF</td>
                            <td><span class="status-pill status-completed">Completed</span></td>
                        </tr>
                        <tr>
                            <td>Dec 28, 2025</td>
                            <td>Emergency Loan Request</td>
                            <td>450,000 RWF</td>
                            <td><span class="status-pill status-pending">Pending</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </main>
    </div>

</body>
</html>
