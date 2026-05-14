<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Details</title>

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
            color:white;
            text-decoration:none;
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
        }

        .nav-links a:hover{
            background:#8b5cf6;
            color:white;
        }

        /* CONTAINER */

        .container{
            max-width:1000px;
            margin:auto;
            padding:40px 20px;
        }

        /* CARD */

        .card{
            background:rgba(255,255,255,0.06);
            border:1px solid rgba(255,255,255,0.08);
            border-radius:24px;
            padding:30px;
            backdrop-filter:blur(15px);
            box-shadow:0 10px 40px rgba(0,0,0,0.4);
        }

        /* PRODUCT */

        .title{
            font-size:36px;
            margin-bottom:10px;
        }

        .meta{
            color:#94a3b8;
            margin-bottom:10px;
        }

        .price{
            font-size:28px;
            font-weight:700;
            color:#22c55e;
            margin:15px 0;
        }

        /* BUTTONS */

        .btn{
            display:inline-block;
            padding:14px 22px;
            border:none;
            border-radius:14px;
            cursor:pointer;
            font-weight:600;
            text-decoration:none;
            transition:0.3s;
        }

        .btn:hover{
            transform:translateY(-3px);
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

        /* ALERTS */

        .alert{
            padding:12px;
            border-radius:14px;
            margin-bottom:15px;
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

        /* REVIEWS */

        .reviews{
            margin-top:30px;
            padding-top:20px;
            border-top:1px solid rgba(255,255,255,0.08);
        }

        .reviews h2{
            margin-bottom:10px;
        }

        .review-item{
            padding:14px;
            margin-top:10px;
            border-radius:14px;
            background:rgba(255,255,255,0.04);
            border:1px solid rgba(255,255,255,0.06);
        }

        .review-meta{
            color:#94a3b8;
            font-size:13px;
            margin-bottom:8px;
        }

        .review-comment{
            color:#e2e8f0;
        }

        /* FORM */

        .review-form{
            margin-top:20px;
            padding-top:20px;
            border-top:1px solid rgba(255,255,255,0.08);
        }

        label{
            display:block;
            margin:10px 0 6px;
            color:#cbd5e1;
            font-size:14px;
        }

        input, select, textarea{
            width:100%;
            padding:12px;
            border-radius:14px;
            border:1px solid transparent;
            background:#1e293b;
            color:white;
            outline:none;
        }

        input:focus, select:focus, textarea:focus{
            border-color:#8b5cf6;
            box-shadow:0 0 0 4px rgba(139,92,246,0.2);
        }

        /* LAYOUT */

        .actions{
            display:flex;
            gap:12px;
            flex-wrap:wrap;
            margin-top:15px;
        }

    </style>

</head>

<body>

<nav>

    <a class="brand" href="${pageContext.request.contextPath}/">
        My<span>Project</span>
    </a>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/products">Products</a>
        <a href="${pageContext.request.contextPath}/cart">Cart</a>
    </div>

</nav>

<div class="container">

    <div class="card">

        <%
            String error = request.getParameter("error");
            String message = request.getParameter("message");
            Object userObj = session.getAttribute("loggedInUser");
        %>

        <% if (error != null && !error.isEmpty()) { %>
        <div class="alert error"><%= error %></div>
        <% } %>

        <% if (message != null && !message.isEmpty()) { %>
        <div class="alert success"><%= message %></div>
        <% } %>

        <c:if test="${empty product}">
            <h2>Product not found</h2>
            <a class="btn btn-secondary" href="${pageContext.request.contextPath}/products">
                Back
            </a>
        </c:if>

        <c:if test="${not empty product}">

            <h1 class="title">${product.name}</h1>

            <div class="meta">Product ID: ${product.id}</div>

            <div class="price">$${product.price}</div>

            <div class="actions">

                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/products">
                    Back
                </a>

                <form method="post" action="${pageContext.request.contextPath}/cart/add">
                    <input type="hidden" name="id" value="${product.id}" />
                    <button class="btn btn-primary" type="submit">
                        Add to Cart
                    </button>
                </form>

            </div>

            <div class="reviews">

                <h2>Reviews</h2>

                <div class="meta">
                    Average rating:
                    <strong><c:out value="${avgRating}"/></strong>
                    / 5 ( <c:out value="${reviewCount}"/> reviews )
                </div>

                <c:if test="${empty reviews}">
                    <p style="color:#94a3b8;">No reviews yet.</p>
                </c:if>

                <c:forEach var="r" items="${reviews}">
                    <div class="review-item">
                        <div class="review-meta">
                            <strong><c:out value="${r.username}"/></strong>
                            • Rating: <c:out value="${r.rating}"/>/5
                        </div>
                        <div class="review-comment">
                            <c:out value="${r.comment}"/>
                        </div>
                    </div>
                </c:forEach>

                <div class="review-form">

                    <h3>Add Review</h3>

                    <% if (userObj == null) { %>

                    <p style="color:#94a3b8;">
                        Please
                        <a href="${pageContext.request.contextPath}/login.jsp"
                           style="color:#8b5cf6;">
                            login
                        </a>
                        to add a review.
                    </p>

                    <% } else { %>

                    <form method="post" action="${pageContext.request.contextPath}/review/add">

                        <input type="hidden" name="productId" value="${product.id}" />

                        <label>Rating</label>
                        <select name="rating" required>
                            <option value="5">5</option>
                            <option value="4">4</option>
                            <option value="3">3</option>
                            <option value="2">2</option>
                            <option value="1">1</option>
                        </select>

                        <label>Comment</label>
                        <textarea name="comment" rows="4" placeholder="Write your review..." required></textarea>

                        <div style="margin-top:12px;">
                            <button class="btn btn-primary" type="submit">
                                Submit Review
                            </button>
                        </div>

                    </form>

                    <% } %>

                </div>

            </div>

        </c:if>

    </div>

</div>

</body>

</html>