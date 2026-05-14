<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Your Cart</title>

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

        /* NAVBAR */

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

        .logo{
            font-size:26px;
            font-weight:700;
            color:white;
            text-decoration:none;
        }

        .logo span{
            color:#8b5cf6;
        }

        .nav-links{
            display:flex;
            gap:16px;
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

        /* CONTAINER */

        .container{
            width:100%;
            max-width:1200px;
            margin:auto;
            padding:40px 20px;
        }

        .page-header{
            margin-bottom:30px;
        }

        .page-header h1{
            font-size:42px;
            margin-bottom:10px;
        }

        .page-header p{
            color:#94a3b8;
            font-size:15px;
        }

        /* CARD */

        .card{
            background:rgba(255,255,255,0.06);
            border:1px solid rgba(255,255,255,0.08);
            border-radius:24px;
            padding:28px;
            backdrop-filter:blur(15px);
            box-shadow:0 10px 40px rgba(0,0,0,0.3);
        }

        /* TABLE */

        .table-wrapper{
            overflow-x:auto;
        }

        table{
            width:100%;
            border-collapse:collapse;
        }

        th{
            text-align:left;
            padding:18px 16px;
            color:#94a3b8;
            border-bottom:1px solid rgba(255,255,255,0.08);
            font-size:14px;
        }

        td{
            padding:18px 16px;
            border-bottom:1px solid rgba(255,255,255,0.05);
        }

        tr:hover{
            background:rgba(255,255,255,0.03);
        }

        .index{
            color:#8b5cf6;
            font-weight:600;
        }

        .product-id{
            color:#a78bfa;
            font-weight:600;
        }

        .price{
            color:#22c55e;
            font-weight:700;
        }

        /* TOTAL */

        .cart-footer{
            margin-top:30px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            flex-wrap:wrap;
            gap:15px;
        }

        .total-box{
            background:rgba(139,92,246,0.15);
            border:1px solid rgba(139,92,246,0.3);
            padding:16px 24px;
            border-radius:18px;
            font-size:20px;
            font-weight:700;
        }

        .total-box span{
            color:#22c55e;
        }

        /* BUTTON */

        .btn{
            display:inline-block;
            padding:14px 22px;
            border:none;
            border-radius:14px;
            text-decoration:none;
            font-weight:600;
            transition:0.3s;
        }

        .btn-primary{
            background:linear-gradient(135deg,#8b5cf6,#6366f1);
            color:white;
        }

        .btn-primary:hover{
            transform:translateY(-2px);
            box-shadow:0 10px 25px rgba(99,102,241,0.35);
        }

        /* EMPTY */

        .empty-cart{
            text-align:center;
            padding:50px 20px;
        }

        .empty-cart h2{
            font-size:32px;
            margin-bottom:15px;
        }

        .empty-cart p{
            color:#94a3b8;
            margin-bottom:25px;
        }

        .cart-count{
            margin-top:8px;
            color:#94a3b8;
            font-size:15px;
        }

        .cart-count strong{
            color:white;
        }

        /* RESPONSIVE */

        @media(max-width:768px){

            nav{
                padding:18px 20px;
            }

            .page-header h1{
                font-size:32px;
            }

            .cart-footer{
                flex-direction:column;
                align-items:stretch;
            }

            .btn{
                width:100%;
                text-align:center;
            }
        }

    </style>
</head>

<body>

<nav>

    <a class="logo" href="${pageContext.request.contextPath}/">
        My<span>Project</span>
    </a>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/products">
            Products
        </a>
    </div>

</nav>

<div class="container">

    <div class="page-header">
        <h1>Your Shopping Cart</h1>

        <div class="cart-count">
            Items in cart:
            <strong>
                <c:out value="${empty cart ? 0 : cart.size()}"/>
            </strong>
        </div>
    </div>

    <div class="card">

        <!-- EMPTY CART -->

        <c:if test="${empty cart}">

            <div class="empty-cart">

                <h2>Your cart is empty</h2>

                <p>
                    Looks like you haven’t added any products yet.
                </p>

                <a class="btn btn-primary"
                   href="${pageContext.request.contextPath}/products">

                    Continue Shopping

                </a>

            </div>

        </c:if>

        <!-- CART TABLE -->

        <c:if test="${not empty cart}">

            <div class="table-wrapper">

                <table>

                    <thead>
                    <tr>
                        <th>#</th>
                        <th>Product ID</th>
                        <th>Product Name</th>
                        <th>Price</th>
                    </tr>
                    </thead>

                    <tbody>

                    <c:set var="total" value="0"/>
                    <c:set var="idx" value="0"/>

                    <c:forEach var="p" items="${cart}">

                        <c:set var="idx" value="${idx + 1}"/>

                        <tr>

                            <td class="index">
                                <c:out value="${idx}"/>
                            </td>

                            <td class="product-id">
                                #${p.id}
                            </td>

                            <td>
                                    ${p.name}
                            </td>

                            <td class="price">
                                $${p.price}
                            </td>

                        </tr>

                        <c:set var="total" value="${total + p.price}"/>

                    </c:forEach>

                    </tbody>

                </table>

            </div>

            <div class="cart-footer">

                <div class="total-box">
                    Total:
                    <span>
                        $<c:out value="${total}"/>
                    </span>
                </div>

                <a class="btn btn-primary"
                   href="${pageContext.request.contextPath}/products">

                    Continue Shopping

                </a>

            </div>

        </c:if>

    </div>

</div>

</body>
</html>