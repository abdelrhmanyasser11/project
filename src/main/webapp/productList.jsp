<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products</title>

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
            z-index:100;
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

        .nav-right{
            display:flex;
            gap:12px;
            align-items:center;
            flex-wrap:wrap;
        }

        .nav-right a, .nav-right button{
            text-decoration:none;
            color:#e2e8f0;
            padding:10px 16px;
            border-radius:12px;
            border:none;
            background:transparent;
            cursor:pointer;
            transition:0.3s;
            font-weight:500;
        }

        .nav-right a:hover, .nav-right button:hover{
            background:#8b5cf6;
            color:white;
        }

        /* CONTAINER */

        .container{
            max-width:1200px;
            margin:auto;
            padding:40px 20px;
        }

        .header{
            text-align:center;
            margin-bottom:40px;
        }

        .header h1{
            font-size:42px;
            margin-bottom:10px;
        }

        .header p{
            color:#94a3b8;
        }

        /* GRID */

        .grid{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
            gap:20px;
        }

        /* CARD */

        .card{
            background:rgba(255,255,255,0.06);
            border:1px solid rgba(255,255,255,0.08);
            border-radius:22px;
            overflow:hidden;
            backdrop-filter:blur(15px);
            transition:0.3s;
        }

        .card:hover{
            transform:translateY(-6px);
            background:rgba(255,255,255,0.08);
        }

        .img{
            height:160px;
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:50px;
            background:linear-gradient(135deg,#8b5cf6,#6366f1);
        }

        .content{
            padding:18px;
        }

        .id{
            color:#94a3b8;
            font-size:12px;
        }

        .name{
            font-size:18px;
            font-weight:600;
            margin:8px 0;
        }

        .price{
            font-size:22px;
            font-weight:700;
            color:#22c55e;
            margin-bottom:12px;
        }

        /* BUTTONS */

        .actions{
            display:flex;
            gap:10px;
        }

        .btn{
            flex:1;
            padding:12px;
            border-radius:14px;
            border:none;
            cursor:pointer;
            font-weight:600;
            text-decoration:none;
            text-align:center;
            transition:0.3s;
            display:inline-block;
        }

        .btn:hover{
            transform:translateY(-2px);
        }

        .btn-primary{
            background:linear-gradient(135deg,#8b5cf6,#6366f1);
            color:white;
        }

        .btn-secondary{
            background:transparent;
            border:1px solid #64748b;
            color:#e2e8f0;
        }

        /* EMPTY */

        .empty{
            text-align:center;
            padding:60px 20px;
            color:#94a3b8;
        }

        .empty h2{
            font-size:28px;
            margin-bottom:10px;
        }

        /* USER */

        .user{
            color:#cbd5e1;
            font-size:14px;
        }

    </style>

</head>

<body>

<nav>

    <a class="brand" href="${pageContext.request.contextPath}/">
        My<span>Project</span>
    </a>

    <div class="nav-right">

        <%
            Object user = session.getAttribute("loggedInUser");
            if (user != null) {
        %>

        <div class="user">
            Welcome, <strong><%= user %></strong>
        </div>

        <a href="${pageContext.request.contextPath}/cart">Cart</a>

        <% if (Boolean.TRUE.equals(session.getAttribute("isAdmin"))) { %>
        <a href="${pageContext.request.contextPath}/admin/products">Admin</a>
        <% } %>

        <a href="${pageContext.request.contextPath}/logout">Logout</a>

        <form method="post"
              action="${pageContext.request.contextPath}/account/delete"
              style="margin:0;">

            <button type="submit">
                Delete
            </button>

        </form>

        <%
        } else {
        %>

        <a href="${pageContext.request.contextPath}/login.jsp">Login</a>

        <%
            }
        %>

    </div>

</nav>

<div class="container">

    <div class="header">
        <h1>Our Products</h1>
        <p>Explore modern collection of products</p>
    </div>

    <c:if test="${empty data}">
        <div class="empty">
            <h2>No Products</h2>
            <p>Try again later</p>
        </div>
    </c:if>

    <c:if test="${not empty data}">

        <div class="grid">

            <c:forEach var="product" items="${data}">

                <div class="card">

                    <div class="img">📦</div>

                    <div class="content">

                        <div class="id">#${product.id}</div>

                        <div class="name">${product.name}</div>

                        <div class="price">$${product.price}</div>

                        <div class="actions">

                            <a class="btn btn-primary"
                               href="${pageContext.request.contextPath}/product?id=${product.id}">
                                View
                            </a>

                            <form method="post"
                                  action="${pageContext.request.contextPath}/cart/add"
                                  style="flex:1;">

                                <input type="hidden" name="id" value="${product.id}" />

                                <button class="btn btn-secondary" type="submit">
                                    Cart
                                </button>

                            </form>

                        </div>

                    </div>

                </div>

            </c:forEach>

        </div>

    </c:if>

</div>

</body>

</html>