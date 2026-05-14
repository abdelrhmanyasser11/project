<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admin Dashboard</title>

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
            color:#fff;
            text-decoration:none;
            letter-spacing:1px;
        }

        .logo span{
            color:#8b5cf6;
        }

        .nav-links{
            display:flex;
            gap:18px;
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

        /* MAIN */

        .container{
            width:100%;
            max-width:1300px;
            margin:auto;
            padding:40px 20px;
        }

        .dashboard-header{
            margin-bottom:35px;
        }

        .dashboard-header h1{
            font-size:42px;
            margin-bottom:10px;
        }

        .dashboard-header p{
            color:#94a3b8;
            font-size:16px;
        }

        /* GRID */

        .grid{
            display:grid;
            grid-template-columns:350px 1fr;
            gap:25px;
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

        .card h2{
            margin-bottom:22px;
            font-size:24px;
        }

        /* FORM */

        .form-group{
            margin-bottom:18px;
        }

        label{
            display:block;
            margin-bottom:8px;
            font-size:14px;
            color:#cbd5e1;
        }

        .input{
            width:100%;
            padding:14px;
            border:none;
            outline:none;
            border-radius:14px;
            background:#1e293b;
            color:white;
            font-size:15px;
            border:1px solid transparent;
            transition:0.3s;
        }

        .input:focus{
            border-color:#8b5cf6;
            box-shadow:0 0 0 4px rgba(139,92,246,0.2);
        }

        /* BUTTONS */

        .btn{
            width:100%;
            padding:14px;
            border:none;
            border-radius:14px;
            font-size:15px;
            font-weight:600;
            cursor:pointer;
            transition:0.3s;
        }

        .btn-primary{
            background:linear-gradient(135deg,#8b5cf6,#6366f1);
            color:white;
        }

        .btn-primary:hover{
            transform:translateY(-2px);
            box-shadow:0 10px 20px rgba(99,102,241,0.35);
        }

        .btn-danger{
            background:#ef4444;
            color:white;
            padding:10px 18px;
            width:auto;
            border-radius:10px;
        }

        .btn-danger:hover{
            background:#dc2626;
        }

        /* ALERTS */

        .alert{
            padding:15px;
            border-radius:14px;
            margin-bottom:20px;
            font-size:14px;
        }

        .alert-error{
            background:rgba(239,68,68,0.15);
            border:1px solid rgba(239,68,68,0.3);
            color:#fecaca;
        }

        .alert-success{
            background:rgba(34,197,94,0.15);
            border:1px solid rgba(34,197,94,0.3);
            color:#bbf7d0;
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
            padding:16px;
            color:#94a3b8;
            font-size:14px;
            border-bottom:1px solid rgba(255,255,255,0.08);
        }

        td{
            padding:18px 16px;
            border-bottom:1px solid rgba(255,255,255,0.05);
            font-size:15px;
        }

        tr:hover{
            background:rgba(255,255,255,0.03);
        }

        .price{
            color:#22c55e;
            font-weight:600;
        }

        .product-id{
            color:#a78bfa;
            font-weight:600;
        }

        .empty{
            text-align:center;
            padding:40px;
            color:#94a3b8;
        }

        /* FOOTER NOTE */

        .note{
            margin-top:20px;
            color:#64748b;
            font-size:14px;
        }

        /* RESPONSIVE */

        @media(max-width:950px){

            .grid{
                grid-template-columns:1fr;
            }

            nav{
                padding:18px 20px;
            }

            .dashboard-header h1{
                font-size:32px;
            }
        }

    </style>
</head>

<body>

<nav>
    <a class="logo" href="${pageContext.request.contextPath}/">
        Admin<span>Panel</span>
    </a>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/products">Products</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</nav>

<div class="container">

    <div class="dashboard-header">
        <h1>Product Dashboard</h1>
        <p>Manage your products with a modern admin interface.</p>
    </div>

    <%
        String error = request.getParameter("error");
        String message = request.getParameter("message");
    %>

    <% if (error != null && !error.isEmpty()) { %>
    <div class="alert alert-error">
        <%= error %>
    </div>
    <% } %>

    <% if (message != null && !message.isEmpty()) { %>
    <div class="alert alert-success">
        <%= message %>
    </div>
    <% } %>

    <div class="grid">

        <!-- ADD PRODUCT -->

        <div class="card">

            <h2>Add Product</h2>

            <form method="post" action="${pageContext.request.contextPath}/admin/products">

                <input type="hidden" name="action" value="add"/>

                <div class="form-group">
                    <label>Product Name</label>
                    <input
                            class="input"
                            type="text"
                            name="name"
                            placeholder="Enter product name"
                            required
                            minlength="2"
                            maxlength="100"
                    />
                </div>

                <div class="form-group">
                    <label>Price</label>
                    <input
                            class="input"
                            type="number"
                            step="0.01"
                            name="price"
                            placeholder="0.00"
                            required
                            min="0"
                    />
                </div>

                <button class="btn btn-primary" type="submit">
                    + Add Product
                </button>

            </form>

            <div class="note">
                Only admins can manage products.
            </div>

        </div>

        <!-- PRODUCTS TABLE -->

        <div class="card">

            <h2>All Products</h2>

            <div class="table-wrapper">

                <table>

                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Action</th>
                    </tr>
                    </thead>

                    <tbody>

                    <c:choose>

                        <c:when test="${not empty products}">

                            <c:forEach var="p" items="${products}">

                                <tr>

                                    <td class="product-id">
                                        #${p.id}
                                    </td>

                                    <td>
                                            ${p.name}
                                    </td>

                                    <td class="price">
                                        $${p.price}
                                    </td>

                                    <td>

                                        <form
                                                method="post"
                                                action="${pageContext.request.contextPath}/admin/products"
                                                style="display:inline;"
                                        >

                                            <input type="hidden" name="action" value="delete"/>
                                            <input type="hidden" name="id" value="${p.id}"/>

                                            <button
                                                    class="btn btn-danger"
                                                    type="submit"
                                                    onclick="return confirm('Delete product #${p.id}?');"
                                            >
                                                Delete
                                            </button>

                                        </form>

                                    </td>

                                </tr>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>

                            <tr>
                                <td colspan="4" class="empty">
                                    No products available.
                                </td>
                            </tr>

                        </c:otherwise>

                    </c:choose>

                    </tbody>

                </table>

            </div>

        </div>

    </div>

</div>

</body>
</html>