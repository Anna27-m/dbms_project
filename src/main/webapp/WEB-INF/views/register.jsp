<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart City - ${isUpdate ? 'Update' : 'Register'}</title>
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
            max-width: 500px;
            margin: 0 auto;
        }
        h2 {
            color: #333;
            text-align: center;
            margin-bottom: 30px;
            font-size: 2em;
        }
        form input {
            width: 100%;
            padding: 12px 15px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 1em;
        }
        .btn {
            display: inline-block;
            width: 100%;
            padding: 12px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border: none;
            border-radius: 8px;
            font-size: 1em;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn:hover {
            background: #5568d3;
        }
        .btn-update {
            background: #f6ad55;
        }
        .btn-update:hover {
            background: #ed8936;
        }
        .btn-secondary {
            background: #48bb78;
            margin-top: 10px;
        }
        .btn-secondary:hover {
            background: #38a169;
        }
        .error {
            color: red;
            text-align: center;
            margin-bottom: 15px;
        }
        .password-note {
            font-size: 0.85em;
            color: #666;
            margin-top: -5px;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>${isUpdate ? ' Update Profile' : ' Register Citizen'}</h2>

    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form action="${isUpdate ? '/update/'.concat(citizen.id) : '/register'}" method="post">
        <c:if test="${isUpdate}">
            <input type="hidden" name="returnToProfile" value="${isProfile ? 'true' : 'false'}" />
        </c:if>
        
        <input type="text" name="name" placeholder="Name" value="${citizen.name}" required />
        <input type="number" name="age" placeholder="Age" value="${citizen.age}" required />
        <input type="text" name="gender" placeholder="Gender" value="${citizen.gender}" required />
        <input type="text" name="address" placeholder="Address" value="${citizen.address}" required />
        <input type="email" name="email" placeholder="Email" value="${citizen.email}" required />
        <input type="password" name="password" placeholder="${isUpdate ? 'New Password (leave blank to keep current)' : 'Password'}" ${isUpdate ? '' : 'required'} />
        
        <c:if test="${isUpdate}">
            <div class="password-note">💡 Leave password blank to keep the current password</div>
        </c:if>
        
        <button type="submit" class="btn ${isUpdate ? 'btn-update' : ''}">
            ${isUpdate ? ' Update' : ' Register'}
        </button>
    </form>

    <a href="${isProfile ? '/profile' : (isUpdate ? '/citizens' : '/')}" class="btn btn-secondary">
         Back to ${isProfile ? 'Profile' : (isUpdate ? 'Citizens List' : 'Login')}
    </a>
</div>
</body>
</html>