<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        body{
            font-family:'Poppins',sans-serif;
            background:#0f172a;
            min-height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            color:white;
        }

        /* CARD */

        .login-box{
            width:100%;
            max-width:420px;
            padding:40px;
            border-radius:24px;
            background:rgba(255,255,255,0.06);
            border:1px solid rgba(255,255,255,0.08);
            backdrop-filter:blur(15px);
            box-shadow:0 10px 40px rgba(0,0,0,0.4);
        }

        h2{
            text-align:center;
            font-size:32px;
            margin-bottom:25px;
        }

        h2 span{
            color:#8b5cf6;
        }

        /* INPUTS */

        .form-group{
            margin-bottom:18px;
        }

        label{
            display:block;
            margin-bottom:8px;
            font-size:14px;
            color:#cbd5e1;
        }

        input{
            width:100%;
            padding:14px;
            border-radius:14px;
            border:1px solid transparent;
            outline:none;
            background:#1e293b;
            color:white;
            font-size:15px;
            transition:0.3s;
        }

        input:focus{
            border-color:#8b5cf6;
            box-shadow:0 0 0 4px rgba(139,92,246,0.2);
        }

        /* BUTTON */

        .btn{
            width:100%;
            padding:14px;
            border:none;
            border-radius:14px;
            font-size:16px;
            font-weight:600;
            cursor:pointer;
            background:linear-gradient(135deg,#8b5cf6,#6366f1);
            color:white;
            transition:0.3s;
        }

        .btn:hover{
            transform:translateY(-3px);
            box-shadow:0 10px 25px rgba(99,102,241,0.35);
        }

        /* FOOTER */

        .footer{
            margin-top:18px;
            text-align:center;
            font-size:14px;
            color:#94a3b8;
        }

        .footer a{
            color:#8b5cf6;
            text-decoration:none;
            font-weight:600;
        }

        /* ALERTS */

        .alert{
            padding:12px;
            border-radius:14px;
            margin-bottom:15px;
            font-size:14px;
        }

        .error{
            background:rgba(239,68,68,0.15);
            border:1px solid rgba(239,68,68,0.3);
            color:#fecaca;
        }

        .success{
            background:rgba(34,197,94,0.15);
            border:1px solid rgba(34,197,94,0.3);
            color:#bbf7d0;
        }

    </style>

</head>

<body>

<div class="login-box">

    <h2>Login <span>Portal</span></h2>

    <%
        String error = request.getParameter("error");
        String message = request.getParameter("message");
    %>

    <% if (message != null && !message.isEmpty()) { %>
    <div class="alert success">
        <%= message %>
    </div>
    <% } %>

    <% if (error != null && !error.isEmpty()) { %>
    <div class="alert error">
        <%= "1".equals(error) ? "Invalid username or password" : error %>
    </div>
    <% } %>

    <form method="POST" action="${pageContext.request.contextPath}/login">

        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" placeholder="Enter username" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required>
        </div>

        <button type="submit" class="btn">
            Sign In
        </button>

    </form>

    <div class="footer">
        Don't have an account?
        <a href="${pageContext.request.contextPath}/register.jsp">Create account</a>
    </div>

</div>

</body>

</html>