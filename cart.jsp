<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Your Cart - ZingVita</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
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

    --danger:#dc2626;

    --shadow:
    0 20px 50px rgba(23,79,54,.12);

}


*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}



body{

    font-family:'Inter','Segoe UI',sans-serif;

    background:
    linear-gradient(
        180deg,
        #fafaf8,
        #f7f6f2
    );

    min-height:100vh;

    display:flex;

    flex-direction:column;

    color:var(--text);

}



main{

    flex:1;

    padding-top:110px;

    padding-bottom:80px;

}



/* ================= TITLE ================= */


.section-heading{

    text-align:center;

    color:var(--primary-dark);

    font-weight:800;

    font-size:32px;

    margin-bottom:35px;

    letter-spacing:-0.5px;

}



.section-heading::after{

    content:"";

    display:block;

    width:70px;

    height:4px;

    background:var(--primary);

    border-radius:20px;

    margin:14px auto 0;

}



/* ================= CART CONTAINER ================= */


.cart-card{

    background:var(--white);

    border:1px solid var(--border);

    border-radius:28px;

    padding:25px;

    box-shadow:var(--shadow);

}



/* ================= EMPTY CART ================= */


.cart-card.text-center{

    border-radius:28px !important;

    padding:45px 35px !important;

}



.cart-card.text-center i{

    width:90px;

    height:90px;

    display:flex;

    align-items:center;

    justify-content:center;

    margin:auto;

    border-radius:50%;

    background:

    linear-gradient(
        135deg,
        var(--primary),
        var(--primary-dark)
    );

    color:#fff !important;

    font-size:42px !important;

    box-shadow:

    0 12px 30px rgba(23,79,54,.25);

}



.cart-card h3{

    color:var(--primary-dark);

    font-weight:800;

}



.text-muted{

    color:var(--muted)!important;

    line-height:1.8;

}



/* ================= TABLE ================= */


.table{

    margin-bottom:0;

    border-collapse:separate;

    border-spacing:0 12px;

}



.table thead th{

    background:var(--primary-light);

    color:var(--primary-dark);

    border:none;

    padding:16px;

    font-weight:700;

}



.table tbody tr{

    background:#fff;

    box-shadow:

    0 6px 18px rgba(23,79,54,.07);

    transition:.3s;

}



.table tbody tr:hover{

    transform:translateY(-3px);

    box-shadow:

    0 12px 28px rgba(23,79,54,.15);

}



.table td,
.table th{

    border:none!important;

    vertical-align:middle;

}



.table td{

    padding:18px 12px;

    font-size:15px;

}



.table tbody tr td:first-child{

    border-radius:16px 0 0 16px;

    font-weight:600;

}



.table tbody tr td:last-child{

    border-radius:0 16px 16px 0;

}



td[data-label="Subtotal"]{

    color:var(--primary);

    font-weight:800;

}



/* ================= QUANTITY BUTTON ================= */


.qty-btn{

    width:36px;

    height:36px;

    border-radius:50%;

    display:inline-flex;

    align-items:center;

    justify-content:center;

    border:1px solid var(--border);

    background:var(--primary-light);

    color:var(--primary-dark);

    font-weight:700;

    transition:.3s;

}



.qty-btn:hover{

    background:var(--primary);

    color:#fff;

    transform:translateY(-2px);

}



/* ================= REMOVE BUTTON ================= */


.btn-danger{

    background:#fff1f2!important;

    color:#dc2626!important;

    border:1px solid #fecaca!important;

    border-radius:12px;

    font-weight:600;

    padding:8px 18px;

}



.btn-danger:hover{

    background:#dc2626!important;

    color:#fff!important;

}



/* ================= CHECKOUT BUTTON ================= */


.btn-buy{

    background:var(--primary);

    color:#fff;

    border:none;

    border-radius:14px;

    padding:14px 28px;

    min-width:260px;

    font-weight:700;

    font-size:15px;

    box-shadow:

    0 12px 25px rgba(23,79,54,.22);

    transition:.3s;

}



.btn-buy:hover{

    background:var(--primary-dark);

    color:#fff;

    transform:translateY(-3px);

}



/* ================= TOTAL ================= */


tfoot th{

    color:var(--primary-dark);

    font-size:18px;

    padding:20px;

    border:none;

}



/* ================= MODAL ================= */


.modal-content{

    border:none;

    border-radius:24px;

    box-shadow:var(--shadow);

}



.modal-header{

    border-bottom:1px solid var(--border);

}



.modal-title{

    color:var(--primary-dark);

    font-weight:800;

}



.modal-body{

    color:var(--muted);

    line-height:1.8;

}



.btn-main{

    background:var(--primary);

    color:#fff;

    border:none;

    border-radius:12px;

    padding:10px 22px;

    font-weight:600;

}



.btn-main:hover{

    background:var(--primary-dark);

    color:#fff;

}



/* ================= MOBILE ================= */


@media(max-width:768px){


main{

    padding-top:90px;

}



.section-heading{

    font-size:26px;

}



.table-responsive{

    border:none;

}



table,
thead,
tbody,
th,
td,
tr{

    display:block;

    width:100%;

}



thead{

    display:none;

}



.table tbody tr{

    margin-bottom:18px;

    border-radius:18px;

    padding:15px;

}



.table td{

    display:flex;

    justify-content:flex-end;

    padding:12px 0;

    position:relative;

}



.table td::before{

    content:attr(data-label);

    position:absolute;

    left:0;

    color:var(--primary);

    font-weight:700;

}



.qty-btn{

    width:32px;

    height:32px;

}



.btn-buy{

    width:100%;

}



}


@media(max-width:450px){

.cart-card.text-center{

    padding:35px 22px!important;

}


}

</style>
</head>

<body>

<jsp:include page="/WEB-INF/views/header.jsp"/>

<main>
<div class="container">

<h2 class="section-heading">Your Cart</h2>

<c:choose>

<c:when test="${empty cart}">

<div class="d-flex justify-content-center align-items-center" 
     style="min-height:60vh;">

    <div class="cart-card text-center p-4" 
         style="max-width:420px;width:100%;border-radius:22px;">

        <div class="mb-3">
            <i class="bi bi-cart-x"
               style="font-size:60px;color:#1f7a63;"></i>
        </div>

        <h3 class="fw-bold mb-2">Your Cart is Empty</h3>

        <p class="text-muted mb-4">
            Looks like you haven’t added any products yet 🌿
        </p>

        <a href="<c:url value='/home' />"
           class="btn btn-buy">
            <i class="bi bi-bag-heart me-2"></i>
            Start Shopping
        </a>

    </div>

</div>

</c:when>

<c:otherwise>

<div class="table-responsive cart-card">

<table class="table text-center align-middle">

<thead class="table-light">
<tr>
<th>Product</th>
<th>Price</th>
<th>Qty</th>
<th>Subtotal</th>
<th>Action</th>
</tr>
</thead>

<tbody>

<c:forEach var="entry" items="${cart}">
<tr>

<td data-label="Product">${entry.key}</td>

<td data-label="Price">₹${entry.value.price}</td>

<td data-label="Qty">

<form action="<c:url value='/update-cart'/>" method="post" style="display:inline;">
    <input type="hidden" name="csrfToken" value="${csrfToken}">
    <input type="hidden" name="name" value="${entry.key}">
    <input type="hidden" name="action" value="decrease">
    <button class="btn btn-outline-secondary qty-btn">-</button>
</form>

<span class="mx-2">${entry.value.qty}</span>

<form action="<c:url value='/update-cart'/>" method="post" style="display:inline;">
    <input type="hidden" name="csrfToken" value="${csrfToken}">
    <input type="hidden" name="name" value="${entry.key}">
    <input type="hidden" name="action" value="increase">
    <button class="btn btn-outline-secondary qty-btn">+</button>
</form>

</td>

<td data-label="Subtotal">
₹${entry.value.qty * entry.value.price}
</td>

<td data-label="Action">

<form action="<c:url value='/update-cart'/>" method="post">
    <input type="hidden" name="csrfToken" value="${csrfToken}">
    <input type="hidden" name="name" value="${entry.key}">
    <input type="hidden" name="action" value="remove">
    <button class="btn btn-danger btn-sm">
        Remove
    </button>
</form>

</td>

</tr>
</c:forEach>

</tbody>

<tfoot>
<tr>
<th colspan="3" class="text-end">Total:</th>
<th colspan="2">₹${total}</th>
</tr>
</tfoot>

</table>

</div>

<div class="text-end mt-3">
<button onclick="checkLogin()" class="btn btn-buy btn-lg">
<i class="bi bi-cart-check"></i> Proceed to Checkout
</button>
</div>

</c:otherwise>
</c:choose>

</div>
</main>

<jsp:include page="/WEB-INF/views/footer.jsp"/>

<script>
function checkLogin(){
    var isLoggedIn = "${sessionScope.username != null}";

    if(isLoggedIn === "true"){
        window.location.href = "<c:url value='/checkout' />";
    }else{
        alert("Please login first!");
        window.location.href = "<c:url value='/SignIn' />";
    }
}
</script>
<!-- RETURN POLICY MODAL -->
<div class="modal fade" id="returnPolicyModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title">Return & Refund Policy</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <div class="modal-body">
        <p><strong>ZingVita Policy:</strong></p>

        <p>
          Due to hygiene and safety standards, all products are <b>non-returnable and non-refundable</b>.
        </p>

        <p>
          Once an order is placed and shipped, it cannot be cancelled or returned.
        </p>

        <p>
          For any damaged or wrong product issues, please contact support within 24 hours.
        </p>
      </div>

      <div class="modal-footer">
        <button class="btn btn-main" data-bs-dismiss="modal">Close</button>
      </div>

    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>