<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Project</title>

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
            color:white;
            min-height:100vh;
        }

        /* NAV */

        nav{
            width:100%;
            padding:18px 40px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            background:rgba(255,255,255,0.05);
            backdrop-filter:blur(12px);
            border-bottom:1px solid rgba(255,255,255,0.08);
            position:sticky;
            top:0;
        }

        .brand{
            font-size:26px;
            font-weight:700;
            text-decoration:none;
            color:white;
        }

        .brand span{
            color:#8b5cf6;
        }

        .nav-links{
            display:flex;
            gap:14px;
        }

        .nav-links a{
            text-decoration:none;
            color:#e2e8f0;
            padding:10px 18px;
            border-radius:12px;
            transition:0.3s;
            font-weight:500;
        }

        .nav-links a:hover{
            background:#8b5cf6;
            color:white;
        }

        .btn-primary{
            background:linear-gradient(135deg,#8b5cf6,#6366f1);
            color:white !important;
        }

        /* CONTAINER */

        .container{
            max-width:1100px;
            margin:auto;
            padding:60px 20px;
        }

        /* HERO */

        .hero{
            text-align:center;
            padding:60px 30px;
            border-radius:24px;
            background:rgba(255,255,255,0.06);
            border:1px solid rgba(255,255,255,0.08);
            backdrop-filter:blur(15px);
            box-shadow:0 10px 40px rgba(0,0,0,0.3);
        }

        .hero h1{
            font-size:44px;
            margin-bottom:15px;
        }

        .hero h1 span{
            color:#8b5cf6;
        }

        .hero p{
            color:#94a3b8;
            font-size:16px;
            margin-bottom:30px;
            line-height:1.6;
        }

        /* BUTTONS */

        .buttons{
            display:flex;
            justify-content:center;
            gap:15px;
            flex-wrap:wrap;
        }

        .btn{
            padding:14px 26px;
            border-radius:14px;
            text-decoration:none;
            font-weight:600;
            transition:0.3s;
            display:inline-block;
        }

        .btn:hover{
            transform:translateY(-3px);
        }

        .btn-main{
            background:linear-gradient(135deg,#8b5cf6,#6366f1);
            color:white;
        }

        .btn-outline{
            border:1px solid #8b5cf6;
            color:#8b5cf6;
        }

        .btn-outline:hover{
            background:#8b5cf6;
            color:white;
        }

        /* FEATURES */

        .features{
            margin-top:40px;
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
            gap:20px;
        }

        .card{
            background:rgba(255,255,255,0.06);
            border:1px solid rgba(255,255,255,0.08);
            border-radius:20px;
            padding:25px;
            backdrop-filter:blur(15px);
            transition:0.3s;
        }

        .card:hover{
            transform:translateY(-5px);
            background:rgba(255,255,255,0.08);
        }

        .card h3{
            color:#8b5cf6;
            margin-bottom:10px;
        }

        .card p{
            color:#94a3b8;
            font-size:14px;
            line-height:1.6;
        }

        /* RESPONSIVE */

        @media(max-width:768px){

            .hero h1{
                font-size:32px;
            }

            nav{
                padding:15px 20px;
            }

        }

    </style>
</head>

<body>

<nav>

    <a class="brand" href="${pageContext.request.contextPath}/">
        My<span>Project</span>
    </a>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
        <a class="btn-primary" href="${pageContext.request.contextPath}/register.jsp">Register</a>
    </div>

</nav>

<div class="container">

    <div class="hero">

        <h1>Welcome to <span>My Project</span></h1>

        <p>
            A modern product management system with authentication,
            clean UI, and scalable backend architecture.
        </p>

        <div class="buttons">

            <a class="btn btn-main" href="${pageContext.request.contextPath}/login.jsp">
                Login Now
            </a>

            <a class="btn btn-outline" href="${pageContext.request.contextPath}/register.jsp">
                Create Account
            </a>

        </div>

    </div>

    <div class="features">

        <div class="card">
            <h3>Secure Auth</h3>
            <p>Login & registration system with session security.</p>
        </div>

        <div class="card">
            <h3>Product System</h3>
            <p>Full CRUD operations for managing products.</p>
        </div>

        <div class="card">
            <h3>Modern UI</h3>
            <p>Glassmorphism design with responsive layout.</p>
        </div>

    </div>

</div>

</body>
</html>