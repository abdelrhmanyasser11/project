<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register</title>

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
            padding:20px;
        }

        /* CARD */

        .box{
            width:100%;
            max-width:450px;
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

        /* INPUT */

        .group{
            margin-bottom:16px;
        }

        label{
            display:block;
            margin-bottom:8px;
            color:#cbd5e1;
            font-size:14px;
        }

        input{
            width:100%;
            padding:14px;
            border-radius:14px;
            border:1px solid transparent;
            background:#1e293b;
            color:white;
            outline:none;
            transition:0.3s;
        }

        input:focus{
            border-color:#8b5cf6;
            box-shadow:0 0 0 4px rgba(139,92,246,0.2);
        }

        /* REQUIREMENTS */

        .req-box{
            margin-top:8px;
            font-size:12px;
            color:#94a3b8;
        }

        .req{
            margin-top:3px;
        }

        .req.valid{
            color:#22c55e;
        }

        .req.invalid{
            color:#ef4444;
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
            margin-top:10px;
            background:linear-gradient(135deg,#8b5cf6,#6366f1);
            color:white;
            transition:0.3s;
        }

        .btn:hover{
            transform:translateY(-3px);
            box-shadow:0 10px 25px rgba(99,102,241,0.35);
        }

        .btn:disabled{
            opacity:0.5;
            cursor:not-allowed;
            transform:none;
        }

        /* FOOTER */

        .footer{
            margin-top:18px;
            text-align:center;
            color:#94a3b8;
            font-size:14px;
        }

        .footer a{
            color:#8b5cf6;
            text-decoration:none;
            font-weight:600;
        }

        /* ALERT */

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

<div class="box">

    <h2>Create <span>Account</span></h2>

    <%
        String error = request.getParameter("error");
        String message = request.getParameter("message");
    %>

    <% if (message != null && !message.isEmpty()) { %>
    <div class="alert success"><%= message %></div>
    <% } %>

    <% if (error != null && !error.isEmpty()) { %>
    <div class="alert error"><%= error %></div>
    <% } %>

    <form method="POST"
          action="${pageContext.request.contextPath}/register"
          id="registerForm">

        <div class="group">

            <label>Username</label>

            <input type="text"
                   id="username"
                   name="username"
                   placeholder="Enter username"
                   required>

            <div class="req-box">
                3-30 chars (letters, numbers, underscore)
            </div>

        </div>

        <div class="group">

            <label>Password</label>

            <input type="password"
                   id="password"
                   name="password"
                   placeholder="Enter password"
                   required>

            <div class="req-box">

                <div id="len" class="req invalid">✗ min 6 characters</div>
                <div id="num" class="req invalid">✗ at least 1 number</div>
                <div id="let" class="req invalid">✗ at least 1 letter</div>

            </div>

        </div>

        <div class="group">

            <label>Confirm Password</label>

            <input type="password"
                   id="confirm"
                   name="confirmPassword"
                   placeholder="confirm password"
                   required>

            <div class="req-box">
                <div id="match" class="req invalid">✗ passwords must match</div>
            </div>

        </div>

        <button class="btn" id="btn" type="submit">
            Create Account
        </button>

    </form>

    <div class="footer">
        Already have account?
        <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
    </div>

</div>

<script>

    const u = document.getElementById("username");
    const p = document.getElementById("password");
    const c = document.getElementById("confirm");
    const btn = document.getElementById("btn");

    function check(){

        const pass = p.value;
        const user = u.value;
        const conf = c.value;

        const len = pass.length >= 6;
        const num = /[0-9]/.test(pass);
        const letc = /[a-zA-Z]/.test(pass);
        const match = pass === conf && pass !== "";

        document.getElementById("len").className = "req " + (len ? "valid" : "invalid");
        document.getElementById("num").className = "req " + (num ? "valid" : "invalid");
        document.getElementById("let").className = "req " + (letc ? "valid" : "invalid");
        document.getElementById("match").className = "req " + (match ? "valid" : "invalid");

        const userOk = /^[A-Za-z0-9_]{3,30}$/.test(user);

        btn.disabled = !(len && num && letc && match && userOk);
    }

    u.addEventListener("input", check);
    p.addEventListener("input", check);
    c.addEventListener("input", check);

    check();

</script>

</body>

</html>