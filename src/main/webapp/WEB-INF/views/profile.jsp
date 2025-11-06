<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart City - Profile</title>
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
            max-width: 800px;
            margin: 0 auto;
        }
        h1 {
            color: #333;
            margin-bottom: 10px;
            font-size: 2.5em;
        }
        .subtitle {
            color: #666;
            margin-bottom: 30px;
            font-size: 1.1em;
        }
        .profile-section {
            background: #f7fafc;
            padding: 30px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .profile-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        .profile-avatar {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 2.5em;
            font-weight: bold;
        }
        .profile-info {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }
        .info-item {
            background: white;
            padding: 20px;
            border-radius: 8px;
            border-left: 4px solid #667eea;
        }
        .info-label {
            color: #666;
            font-size: 0.85em;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 5px;
        }
        .info-value {
            color: #333;
            font-size: 1.2em;
            font-weight: 600;
        }
        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s;
            border: none;
            cursor: pointer;
            font-size: 1em;
        }
        .btn:hover {
            background: #5568d3;
        }
        .btn-edit {
            background: #f6ad55;
        }
        .btn-edit:hover {
            background: #ed8936;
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
            <a href="/profile" class="active">Profile</a>
            <a href="/services">Services</a>
        </div>
        <div class="logout-btn">
            <a href="/logout">Logout</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container">
            <h1>My Profile</h1>
            <p class="subtitle">View and manage your personal information</p>

            <div class="profile-section">
                <div class="profile-header">
                    <div class="profile-avatar">
                        ${citizen.name.substring(0, 1).toUpperCase()}
                    </div>
                    <a href="/edit-profile" class="btn btn-edit">Edit Profile</a>
                </div>

                <div class="profile-info">
                    <div class="info-item">
                        <div class="info-label">Full Name</div>
                        <div class="info-value">${citizen.name}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Email Address</div>
                        <div class="info-value">${citizen.email}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Age</div>
                        <div class="info-value">${citizen.age} years</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Gender</div>
                        <div class="info-value">${citizen.gender}</div>
                    </div>
                    <div class="info-item" style="grid-column: span 2;">
                        <div class="info-label">Address</div>
                        <div class="info-value">${citizen.address}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Citizen ID</div>
                        <div class="info-value">#${citizen.id}</div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>