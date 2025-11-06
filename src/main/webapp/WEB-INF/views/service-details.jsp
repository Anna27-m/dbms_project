<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart City - ${serviceTitle}</title>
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
            max-width: 1200px;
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
        .back-btn {
            display: inline-block;
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            margin-bottom: 20px;
            transition: background 0.3s;
        }
        .back-btn:hover {
            background: #5568d3;
        }
        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }
        .service-card {
            background: #f7fafc;
            border-radius: 12px;
            padding: 25px;
            border-left: 5px solid #667eea;
            transition: all 0.3s;
        }
        .service-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }
        .service-card.hospital {
            border-left-color: #f5576c;
        }
        .service-card.transport {
            border-left-color: #00f2fe;
        }
        .service-name {
            font-size: 1.4em;
            font-weight: 600;
            color: #333;
            margin-bottom: 15px;
        }
        .service-info {
            margin: 10px 0;
            color: #555;
            line-height: 1.6;
        }
        .service-info strong {
            color: #333;
            display: inline-block;
            min-width: 120px;
        }
        .availability-badge {
            display: inline-block;
            padding: 5px 12px;
            background: #48bb78;
            color: white;
            border-radius: 20px;
            font-size: 0.85em;
            margin-top: 10px;
        }
        .no-services {
            text-align: center;
            padding: 60px 20px;
            color: #666;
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
            <a href="/services" class="back-btn">Back to Services</a>
            
            <h1>${serviceTitle}</h1>
            <p class="subtitle">Browse available ${serviceType} services in your city</p>

            <c:choose>
                <c:when test="${empty services}">
                    <div class="no-services">
                        <h3>No services available at the moment</h3>
                        <p>Please check back later</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="services-grid">
                        <c:forEach items="${services}" var="service">
                            <div class="service-card ${service.serviceType}">
                                <div class="service-name">${service.name}</div>
                                
                                <c:if test="${not empty service.description}">
                                    <div class="service-info">
                                        <strong>Services:</strong> ${service.description}
                                    </div>
                                </c:if>
                                
                                <c:if test="${not empty service.address}">
                                    <div class="service-info">
                                        <strong>Address:</strong> ${service.address}
                                    </div>
                                </c:if>
                                
                                <c:if test="${not empty service.phone}">
                                    <div class="service-info">
                                        <strong>Contact:</strong> ${service.phone}
                                    </div>
                                </c:if>
                                
                                <c:if test="${not empty service.additionalInfo}">
                                    <div class="service-info">
                                        <strong>Info:</strong> ${service.additionalInfo}
                                    </div>
                                </c:if>
                                
                                <c:if test="${not empty service.availability}">
                                    <div class="availability-badge">${service.availability}</div>
                                </c:if>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>