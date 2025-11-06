<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart City - Home</title>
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
            padding: 40px 20px;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.3);
            max-width: 1200px;
            margin: 0 auto;
        }
        h2 {
            color: #333;
            text-align: center;
            margin-bottom: 30px;
            font-size: 2em;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        th {
            background: #667eea;
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
        }
        td {
            padding: 12px 15px;
            border-bottom: 1px solid #e2e8f0;
        }
        tr:hover {
            background: #f7fafc;
        }
        .btn-container {
            text-align: center;
            margin-top: 30px;
        }
        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 0 10px;
            transition: background 0.3s;
        }
        .btn:hover {
            background: #5568d3;
        }
        .btn-secondary {
            background: #48bb78;
        }
        .btn-secondary:hover {
            background: #38a169;
        }
        .btn-small {
            padding: 6px 12px;
            font-size: 0.9em;
            margin: 0 3px;
        }
        .btn-edit {
            background: #f6ad55;
        }
        .btn-edit:hover {
            background: #ed8936;
        }
        .btn-delete {
            background: #fc8181;
        }
        .btn-delete:hover {
            background: #f56565;
        }
        .no-data {
            text-align: center;
            padding: 40px;
            color: #666;
            font-size: 1.1em;
        }
        .action-buttons {
            display: flex;
            gap: 5px;
        }
    </style>
    <script>
        function confirmDelete(id, name) {
            if (confirm('Are you sure you want to delete ' + name + '?')) {
                window.location.href = '/delete/' + id;
            }
        }
    </script>
</head>
<body>
<div class="container">
    <h2>Registered Citizens</h2>

    <c:choose>
        <c:when test="${empty citizens}">
            <div class="no-data">
                <p>No citizens registered yet.</p>
            </div>
        </c:when>
        <c:otherwise>
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Age</th>
                    <th>Gender</th>
                    <th>Address</th>
                    <th>Email</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${citizens}" var="citizen">
                    <tr>
                        <td>${citizen.id}</td>
                        <td>${citizen.name}</td>
                        <td>${citizen.age}</td>
                        <td>${citizen.gender}</td>
                        <td>${citizen.address}</td>
                        <td>${citizen.email}</td>
                        <td>
                            <div class="action-buttons">
                                <a href="/edit/${citizen.id}" class="btn btn-small btn-edit">Edit</a>
                                <a href="javascript:void(0);" 
                                   onclick="confirmDelete(${citizen.id}, '${citizen.name}')" 
                                   class="btn btn-small btn-delete">Delete</a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

    <div class="btn-container">
        <a href="/register" class="btn btn-secondary">Add New Citizen</a>
        <a href="/" class="btn">Back to Login</a>
    </div>
</div>
</body>
</html>