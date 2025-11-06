<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart City - Services</title>
    <link rel="icon" href="data:,">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
        }
        .sidebar {
            width: 250px;
            background: white;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
            padding: 30px 0;
            position: fixed;
            height: 100vh;
            left: 0;
            top: 0;
        }
        .sidebar-header {
            padding: 0 20px 30px;
            border-bottom: 2px solid #e2e8f0;
            text-align: center;
        }
        .sidebar-header h2 {
            color: #667eea;
            font-size: 1.5em;
            margin-bottom: 5px;
        }
        .sidebar-header p {
            color: #666;
            font-size: 0.9em;
        }
        .sidebar-menu {
            margin-top: 20px;
        }
        .sidebar-menu a {
            display: flex;
            align-items: center;
            padding: 15px 20px;
            color: #333;
            text-decoration: none;
            transition: all 0.3s;
            border-left: 4px solid transparent;
        }
        .sidebar-menu a:hover {
            background: #f7fafc;
            border-left-color: #667eea;
            color: #667eea;
        }
        .sidebar-menu a.active {
            background: #eef2ff;
            border-left-color: #667eea;
            color: #667eea;
            font-weight: 600;
        }
        .logout-btn {
            position: absolute;
            bottom: 20px;
            left: 20px;
            right: 20px;
        }
        .logout-btn a {
            display: block;
            padding: 12px;
            background: #fc8181;
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s;
        }
        .logout-btn a:hover {
            background: #f56565;
        }
        .main-content {
            margin-left: 250px;
            padding: 40px;
            width: calc(100% - 250px);
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.3);
            max-width: 1000px;
            margin: 0 auto;
        }
        h1 {
            color: #333;
            margin-bottom: 10px;
            font-size: 2.5em;
        }
        .subtitle {
            color: #666;
            margin-bottom: 40px;
            font-size: 1.1em;
        }
        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 30px;
            margin-top: 30px;
        }
        .service-card {
            background: linear-gradient(135deg, #f7fafc 0%, #edf2f7 100%);
            border-radius: 15px;
            padding: 40px 30px;
            text-align: center;
            transition: all 0.3s;
            border: 2px solid transparent;
            cursor: pointer;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            border-color: #667eea;
        }
        .service-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2em;
            color: white;
            font-weight: bold;
        }
        .service-card.hospital .service-icon {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        .service-card.transport .service-icon {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }
        .service-card.feedback .service-icon {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
        }
        .service-title {
            font-size: 1.4em;
            font-weight: 600;
            color: #333;
            margin-bottom: 10px;
        }
        .service-description {
            color: #666;
            font-size: 0.95em;
            line-height: 1.5;
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="sidebar-header">
            <h2>Smart City</h2>
            <p>Citizen Portal</p>
        </div>
        <div class="sidebar-menu">
            <a href="/profile">Profile</a>
            <a href="/services" class="active">Services</a>
        </div>
        <div class="logout-btn">
            <a href="/logout">Logout</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container">
            <h1>Services</h1>
            <p class="subtitle">Access various city services and utilities</p>

            <div class="services-grid">
                <!-- Hospital Service -->
                <a href="/services/hospital" class="service-card hospital">
                    <div class="service-icon">H</div>
                    <div class="service-title">Hospital</div>
                    <div class="service-description">Book appointments, view medical records, and access healthcare services</div>
                </a>

                <!-- Transport Service -->
                <a href="/services/transport" class="service-card transport">
                    <div class="service-icon">T</div>
                    <div class="service-title">Transport</div>
                    <div class="service-description">Plan routes, check schedules, and manage public transportation</div>
                </a>

                <!-- Feedback Service -->
                <a href="/services/feedback" class="service-card feedback">
                    <div class="service-icon">F</div>
                    <div class="service-title">Feedback</div>
                    <div class="service-description">Share your feedback, report issues, and help improve our city</div>
                </a>
            </div>
        </div>
    </div>
</body>
</html