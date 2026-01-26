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
<%
    String success = request.getParameter("success");
    if ("true".equals(success)) {
%>
    <script>
        alert("Deposit submitted successfully and is pending approval.");
    </script>
<%
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit Funds | Kinini SACCO</title>
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-orange: #FF8C00;
            --sidebar-dark: #1e1e26;
            --bg-light: #f4f7f6;
            --white: #ffffff;
            --border: #ddd;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Kumbh Sans', sans-serif;
        }

        body {
            display: flex;
            background-color: var(--bg-light);
            height: 100vh;
        }

        /* SIDEBAR (Keeping your previous style) */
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
        .nav-item {
            padding: 15px 30px;
            display: flex;
            align-items: center;
            text-decoration: none;
            color: #b0b0b0;
            transition: 0.3s;
        }

        .nav-item:hover, .nav-item.active {
            background-color: rgba(255, 140, 0, 0.1);
            color: var(--primary-orange);
            border-left: 4px solid var(--primary-orange);
        }

        /* MAIN CONTENT */
        .main-content {
            flex-grow: 1;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
        }
        .top-nav { background: var(--white); height: 70px; display: flex; align-items: center; justify-content: flex-end; padding: 0 40px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .user-profile { display: flex; align-items: center; gap: 12px; font-weight: 600; }
        .user-avatar { width: 40px; height: 40px; background: var(--primary-orange); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 18px; }

        .top-nav {
            background: var(--white);
            height: 70px;
            display: flex;
            align-items: center;
            justify-content: flex-end;
            padding: 0 40px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }

        /* DEPOSIT FORM SECTION */
        .content-wrapper {
            padding: 40px;
            display: flex;
            justify-content: center;
        }

        .form-container {
            background: var(--white);
            width: 100%;
            max-width: 600px;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
        }

        .form-container h2 {
            margin-bottom: 10px;
            font-size: 24px;
            color: var(--sidebar-dark);
        }

        .form-container p {
            color: #666;
            margin-bottom: 30px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--sidebar-dark);
        }

        .form-group input, .form-group select {
            width: 100%;
            padding: 12px 15px;
            border: 1.5px solid var(--border);
            border-radius: 8px;
            outline: none;
            font-size: 16px;
            transition: 0.3s;
        }

        .form-group input:focus, .form-group select:focus {
            border-color: var(--primary-orange);
        }

        .btn-deposit {
            width: 100%;
            background: var(--primary-orange);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 10px;
        }

        .btn-deposit:hover {
            background: #e67e00;
            box-shadow: 0 5px 15px rgba(255, 140, 0, 0.3);
        }

        /* Info Box */
        .info-box {
            background: #fff9f0;
            border-left: 4px solid var(--primary-orange);
            padding: 15px;
            margin-bottom: 25px;
            font-size: 13px;
            color: #856404;
        }
        .logout { margin-top: auto; color: #ff4d4d; }
    </style>
</head>
<body>

       <aside class="sidebar">
           <div class="sidebar-logo">Kinini<span>SACCO</span></div>
           <ul class="nav-menu">
               <li><a href="dashboard.jsp" class="nav-item ">Dashboard</a></li>
               <li><a href="deposit.jsp" class="nav-item active">Deposit</a></li>
               <li><a href="#" class="nav-item">Loan Request</a></li>
               <li><a href="#" class="nav-item">My Account</a></li>
               <li><a href="#" class="nav-item">Transaction History</a></li>
               <li><a href="view_deposit.jsp" class="nav-item">Deposit History</a></li>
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
            <div class="form-container">
                <h2>Deposit Funds</h2>
                <p>Add money to your savings account securely.</p>

                <div class="info-box">
                    <strong>Note:</strong> Deposits via Mobile Money or Bank may take up to 5 minutes to reflect in your history.
                </div>

                <form action="deposit_process" method="POST" enctype="multipart/form-data">

                    <div class="form-group">
                        <label for="amount">Amount (RWF)</label>
                        <input type="number" id="amount" name="amount" placeholder="e.g. 50000" step="0.01" required>
                    </div>

                    <div class="form-group">
                        <label for="method">Payment Method</label>
                        <select id="method" name="method" required>
                            <option value="" disabled selected>Select Method</option>
                            <option value="CASH">CASH</option>
                            <option value="MOBILE_MONEY">MOBILE MONEY</option>
                            <option value="BANK">BANK</option>
                        </select>
                    </div>
                     <div class="form-group">
                         <label for="proof">Proof</label>
                         <input type="file" id="proof" name="proof" accept="pdf,jpg,png">
                     </div>
                    <div class="form-group">
                        <label for="reference">Reference / Transaction ID</label>
                        <input type="text" id="reference" name="reference" placeholder="Enter receipt or transaction number">
                    </div>

                    <button type="submit" class="btn-deposit">Confirm Deposit</button>
                </form>
            </div>
        </main>
    </div>
<script>
    const amountInput = document.getElementById("amount");
    const referenceInput = document.getElementById("reference");

    // Listen for the "input" event on the amount field
    amountInput.addEventListener('input', () => {
        // Only generate a reference if the user has started typing an amount
        if (amountInput.value.length > 0) {
            // Generate a random 6-digit number
            let randomNumber = Math.floor(100000 + Math.random() * 900000);

            // Format: Kinini-sacco followed by the random number
            referenceInput.value = `Kinini-sacco-${randomNumber}`;
        } else {
            // Clear reference if amount is cleared
            referenceInput.value = "";
        }
    });
</script>
</body>
</html>