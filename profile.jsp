<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>User Profile | ZingVita</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

<style>
:root{
    --primary:#174f36;
    --primary-dark:#0d2f21;
    --primary-light:#eef5ef;
    --cream:#f7f6f2;
    --white:#ffffff;
    --text:#233229;
    --muted:#6b7280;
    --border:#e6ebe6;
    --shadow:0 12px 35px rgba(23,79,54,.10);
    --shadow-hover:0 20px 45px rgba(23,79,54,.18);
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Inter',sans-serif;
    background:var(--cream);
    color:var(--text);
    padding-top:90px;
}

.container{
    max-width:1200px;
}

/* ================= HEADER ================= */

.profile-header{

    position:relative;

    overflow:hidden;

    background:linear-gradient(135deg,#174f36,#0d2f21);

    color:#fff;

    border-radius:28px;

    padding:38px;

    margin-bottom:35px;

    display:flex;

    justify-content:space-between;

    align-items:center;

    flex-wrap:wrap;

    gap:20px;

    box-shadow:0 20px 45px rgba(23,79,54,.18);

}

.profile-header::before{

    content:"";

    position:absolute;

    width:280px;

    height:280px;

    background:rgba(255,255,255,.06);

    border-radius:50%;

    right:-90px;

    top:-90px;

}

.profile-left{

    position:relative;

    z-index:2;

}

.profile-left h2{

    font-size:34px;

    font-weight:800;

    margin-bottom:8px;

}

.profile-left span{

    display:block;

    font-size:20px;

    font-weight:600;

    margin-bottom:8px;

}

.profile-left p{

    opacity:.9;

    font-size:15px;

    margin:0;

}

/* ================= BUTTON ================= */

.btn-contact{

    position:relative;

    z-index:2;

    background:#fff;

    color:var(--primary);

    padding:14px 24px;

    border-radius:50px;

    text-decoration:none;

    font-weight:700;

    transition:.3s;

    display:flex;

    align-items:center;

    gap:8px;

}

.btn-contact:hover{

    background:#f4f4f4;

    color:var(--primary-dark);

    transform:translateY(-3px);

}

/* ================= ORDER CARD ================= */

.order-card{

    background:#fff;

    border-radius:22px;

    border:1px solid var(--border);

    overflow:hidden;

    transition:.35s;

    box-shadow:var(--shadow);

    height:100%;

}

.order-card:hover{

    transform:translateY(-6px);

    box-shadow:var(--shadow-hover);

}

.order-header{

    padding:18px 22px;

    display:flex;

    justify-content:space-between;

    align-items:center;

    background:#fafaf8;

    border-bottom:1px solid var(--border);

    font-weight:700;

    color:var(--primary);

}

.status{

    background:#dff5e4;

    color:#15803d;

    padding:6px 12px;

    border-radius:40px;

    font-size:12px;

}

.order-body{

    padding:22px;

    color:var(--muted);

    line-height:1.8;

}

.info-line{

    display:flex;

    gap:12px;

    margin-bottom:16px;

    align-items:flex-start;

}

.info-line i{

    color:var(--primary);

    font-size:18px;

    min-width:22px;

    margin-top:2px;

}

.items{

    margin-top:12px;

    padding-left:25px;

}

.items li{

    margin-bottom:8px;

    color:var(--text);

}

/* ================= EMPTY ================= */

.empty-state{

    min-height:65vh;

    display:flex;

    justify-content:center;

    align-items:center;

}

.empty-card{

    width:100%;

    max-width:460px;

    background:#fff;

    border-radius:28px;

    padding:45px 35px;

    text-align:center;

    box-shadow:var(--shadow);

    border:1px solid var(--border);

}

.icon-box{

    width:85px;

    height:85px;

    margin:auto;

    margin-bottom:22px;

    border-radius:50%;

    background:var(--primary-light);

    display:flex;

    justify-content:center;

    align-items:center;

}

.icon-box i{

    font-size:34px;

    color:var(--primary);

}

.empty-card h4{

    color:var(--primary-dark);

    font-weight:800;

}

.empty-card p{

    margin:18px 0 28px;

    color:var(--muted);

    line-height:1.7;

}

/* ================= SHOP BUTTON ================= */

.btn-success{

    background:var(--primary);

    border:none;

    border-radius:14px;

    padding:14px;

    font-weight:700;

}

.btn-success:hover{

    background:var(--primary-dark);

}

/* ================= MOBILE ================= */

@media(max-width:768px){

    body{

        padding-top:80px;

    }

    .profile-header{

        padding:28px 22px;

        flex-direction:column;

        text-align:center;

    }

    .profile-left h2{

        font-size:28px;

    }

    .profile-left span{

        font-size:18px;

    }

    .btn-contact{

        width:100%;

        justify-content:center;

    }

    .order-header{

        flex-direction:column;

        gap:10px;

        text-align:center;

    }

    .order-body{

        padding:18px;

    }

    .empty-card{

        padding:35px 24px;

    }

}

</style>

</head> <body>

<jsp:include page="/WEB-INF/views/header.jsp" />

<div class="container py-2">

<!-- ===========================
        PROFILE HEADER
=========================== -->

<div class="profile-header">

    <div class="profile-left">

        <h2>Hello 👋</h2>

        <span>
            <c:out value="${sessionScope.username}" />
        </span>

        <p>
            Track your orders, manage your profile and get support anytime.
            Thank you for shopping with ZingVita.
        </p>

    </div>

    <a href="<c:url value='/contact' />" class="btn-contact">

        <i class="bi bi-chat-dots-fill"></i>

        Need Help?

    </a>

</div>

<!-- ===========================
        ORDERS
=========================== -->

<c:choose>

<c:when test="${not empty orders}">

<div class="row g-4">

<c:forEach var="order" items="${orders}">

<div class="col-lg-6 col-md-6 col-12">

<div class="order-card">

<!-- ===========================
        CARD HEADER
=========================== -->

<div class="order-header">

    <span>

        <i class="bi bi-bag-check-fill me-2"></i>

        Order #<c:out value="${order.id}" />

    </span>

    <span class="status">

        <i class="bi bi-check-circle-fill me-1"></i>

        Completed

    </span>

</div>

<!-- ===========================
        CARD BODY
=========================== -->

<div class="order-body">

<div class="info-line">

    <i class="bi bi-telephone-fill"></i>

    <div>

        <strong>Contact</strong><br>

        <c:out value="${order.contact}" />

    </div>

</div>

<div class="info-line">

    <i class="bi bi-geo-alt-fill"></i>

    <div>

        <strong>Shipping Address</strong><br>

        <c:out value="${order.address}" />

        <c:if test="${not empty order.landmark}">
            ,
            <c:out value="${order.landmark}" />
        </c:if>

        <br>

        <c:out value="${order.city}" />

        -

        <c:out value="${order.pincode}" />

    </div>

</div>

<div class="info-line">

    <i class="bi bi-credit-card-fill"></i>

    <div>

        <strong>Payment ID</strong><br>

        <c:out value="${order.razorpayPaymentId}" />

    </div>

</div>

<strong class="d-block mb-2">

    <i class="bi bi-box-seam me-2"></i>

    Purchased Items

</strong>

<ul class="items"> <c:forEach var="item" items="${order.cartMap.values()}">

    <li>

        <strong>
            <c:out value="${item.name}" />
        </strong>

        &nbsp;×&nbsp;

        <c:out value="${item.qty}" />

        &nbsp;–&nbsp;

        <span class="fw-semibold text-success">

            ₹<c:out value="${item.price}" />

        </span>

    </li>

</c:forEach>

</ul>

</div> <!-- order-body -->

</div> <!-- order-card -->

</div> <!-- col -->

</c:forEach>

</div> <!-- row -->

</c:when>

<c:otherwise>

<!-- ===========================
        EMPTY STATE
=========================== -->

<div class="empty-state">

    <div class="empty-card">

        <div class="icon-box">

            <i class="bi bi-bag-x"></i>

        </div>

        <h4 class="fw-bold mt-3">

            No Orders Yet

        </h4>

        <p class="text-muted mt-2">

            You haven't placed any orders yet.<br>

            Start exploring our natural wellness products 🌿

        </p>

        <a href="<c:url value='/home' />"
           class="btn btn-success btn-lg w-100">

            <i class="bi bi-cart3 me-2"></i>

            Start Shopping

        </a>

    </div>

</div>

</c:otherwise>

</c:choose> </div> <!-- container -->

<!-- ===========================
        BOOTSTRAP JS
=========================== -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>

document.addEventListener("DOMContentLoaded", function () {

    /* Smooth hover animation */

    document.querySelectorAll(".order-card").forEach(function(card){

        card.addEventListener("mouseenter", function(){

            this.style.transform = "translateY(-6px)";

        });

        card.addEventListener("mouseleave", function(){

            this.style.transform = "translateY(0)";

        });

    });

});

</script>

</body>
</html>