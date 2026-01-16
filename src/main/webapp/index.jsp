<%@ page language="java" contentType="text/html" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kinini SACCO | Savings & Empowerment</title>
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        /* CSS VARIABLES */
        :root {
            --primary-orange: #FF8C00;
            --secondary-orange: #e67e00;
            --dark-bg: #121212;
            --light-gray: #f9f9f9;
            --text-dark: #333;
            --white: #ffffff;
        }

        /* GLOBAL STYLES */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Kumbh Sans', sans-serif;
            scroll-behavior: smooth;
        }

        body {
            line-height: 1.6;
            color: var(--text-dark);
            background-color: var(--white);
        }

        /* NAVIGATION */
        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 8%;
            background: var(--white);
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .logo {
            font-size: 26px;
            font-weight: 700;
            color: var(--dark-bg);
            letter-spacing: -1px;
        }

        .logo span {
            color: var(--primary-orange);
        }

        .nav-links {
            list-style: none;
            display: flex;
            gap: 25px;
        }

        .nav-links a {
            text-decoration: none;
            color: var(--text-dark);
            font-weight: 500;
            transition: 0.3s;
        }

        .nav-links a:hover {
            color: var(--primary-orange);
        }

        .nav-buttons .btn-login {
            text-decoration: none;
            color: var(--text-dark);
            margin-right: 20px;
            font-weight: 600;
        }

        .btn-cta {
            background: var(--primary-orange);
            color: white;
            padding: 12px 28px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
            border: none;
            cursor: pointer;
        }

        .btn-cta:hover {
            background: var(--secondary-orange);
            box-shadow: 0 4px 15px rgba(255, 140, 0, 0.3);
        }

        /* HERO SECTION */
        .hero {
            height: 85vh;
background: url('https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?auto=format&fit=crop&q=80&w=2071') no-repeat center center/cover;
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            padding: 0 20px;
        }

        .hero-content h1 {
            font-size: 3.5rem;
            margin-bottom: 20px;
            font-weight: 700;
        }

        .hero-content p {
            font-size: 1.2rem;
            margin-bottom: 30px;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
        }

        /* SECTION STYLING */
        section {
            padding: 100px 10%;
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 50px;
            position: relative;
        }

        .section-title::after {
            content: '';
            width: 60px;
            height: 4px;
            background: var(--primary-orange);
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
        }

        /* ABOUT US */
        #about {
            background: var(--light-gray);
            display: flex;
            align-items: center;
            gap: 50px;
        }

        .about-text {
            flex: 1;
        }

        .about-text h2 {
            margin-bottom: 20px;
            color: var(--primary-orange);
        }

        .about-image {
            flex: 1;
        }

        .about-image img {
            width: 100%;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        /* CONTACT SECTION */
        .contact-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
        }

        .contact-info h3 {
            margin-bottom: 20px;
            color: var(--primary-orange);
        }

        .info-item {
            margin-bottom: 20px;
        }

        .info-item strong {
            display: block;
            color: var(--dark-bg);
        }

        .contact-form {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
        }

        .form-group input, .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            outline: none;
        }

        .form-group input:focus {
            border-color: var(--primary-orange);
        }

        /* FOOTER */
        footer {
            background: var(--dark-bg);
            color: white;
            padding: 50px 10% 20px;
            text-align: center;
        }

        .footer-content {
            margin-bottom: 30px;
        }

        .footer-bottom {
            border-top: 1px solid #333;
            padding-top: 20px;
            font-size: 14px;
            color: #888;
        }

        /* RESPONSIVE */
        @media (max-width: 768px) {
            #about, .contact-container {
                grid-template-columns: 1fr;
                flex-direction: column;
            }
            .hero-content h1 { font-size: 2.5rem; }
        }
    </style>
</head>
<body>

    <nav>
        <div class="logo">Kinini<span>SACCO</span></div>
        <ul class="nav-links">
            <li><a href="#">Home</a></li>
            <li><a href="#about">About Us</a></li>
            <li><a href="#contact">Contact Us</a></li>
        </ul>
        <div class="nav-buttons">
            <a href="login.jsp" class="btn-login">Log In</a>
            <a href="registration.jsp" class="btn-cta">Get Started</a>
        </div>
    </nav>

    <header class="hero">
        <div class="hero-content">
            <h1>Start Your Journey of Saving Now</h1>
            <p>Reliable financial growth for our community. Join thousands of members who trust Kinini SACCO for secure savings and affordable credit.</p>
            <a href="registration.jsp" class="btn-cta">Join the Community</a>
        </div>
    </header>

    <section id="about">
        <div class="about-text">
            <h2 class="section-title" style="text-align: left; margin-left: 0;">Who We Are</h2>
            <p>Kinini SACCO is more than just a financial institution; we are a community-focused SACCO dedicated to helping local people achieve financial independence. We empower our members to make regular savings and access affordable credit to build something greater for their families and the future.</p>
            <br>
            <p>Our mission is to foster a culture of saving and provide the financial tools needed for local businesses and individuals to thrive.</p>
        </div>
        <div class="about-image">
            <img src="https://images.unsplash.com/photo-1556742044-3c52d6e88c62?auto=format&fit=crop&q=80&w=800" alt="Saving Together">
        </div>
    </section>

    <section id="contact">
        <h2 class="section-title">Get In Touch</h2>
        <div class="contact-container">
            <div class="contact-info">
                <h3>Our Office Details</h3>
                <div class="info-item">
                    <strong>Location:</strong>
                    24KN Kinini Plaza, Finance Street, Rulindo, Rwanda
                </div>
                <div class="info-item">
                    <strong>Email Address:</strong>
                    info@kininisacco.com | support@kininisacco.com
                </div>
                <div class="info-item">
                    <strong>Phone Numbers:</strong>
                    +250 784 961 277 | +250 732 555 702
                </div>
                <div class="info-item">
                    <strong>Working Days:</strong>
                    Monday - Friday: 8:00 AM - 5:00 PM<br>
                    Saturday: 9:00 AM - 1:00 PM
                </div>
            </div>

            <div class="contact-form">
                <form>
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" placeholder="Enter your name">
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" placeholder="Enter your email">
                    </div>
                    <div class="form-group">
                        <label>Message</label>
                        <textarea rows="5" placeholder="How can we help you?"></textarea>
                    </div>
                    <button type="submit" class="btn-cta" style="width: 100%;">Send Message</button>
                </form>
            </div>
        </div>
    </section>

    <footer>
        <div class="footer-content">
            <div class="logo" style="color: white; margin-bottom: 20px;">Kinini<span style="color: var(--primary-orange);">SACCO</span></div>
            <p>Building a better financial future, one member at a time.</p>
        </div>
        <div class="footer-bottom">
            &copy; 2026 Kinini SACCO. All Rights Reserved.
        </div>
    </footer>

</body>
</html>