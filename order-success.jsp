<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    response.setHeader("X-Frame-Options", "DENY");
    response.setHeader("X-Content-Type-Options", "nosniff");
    response.setHeader("X-XSS-Protection", "1; mode=block");

    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<title>Order Success - ZingVita</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">


<meta http-equiv="Content-Security-Policy"
content="
default-src 'self';
style-src 'self' https://fonts.googleapis.com https://cdn.jsdelivr.net 'unsafe-inline';
font-src https://fonts.gstatic.com;
script-src 'self' 'unsafe-inline';
img-src 'self' data:;
">


<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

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

    --shadow:0 20px 50px rgba(23,79,54,.12);

}


*{

    margin:0;
    padding:0;
    box-sizing:border-box;

}


body{

    font-family:'Inter',sans-serif;

    background:
    linear-gradient(180deg,#fafaf8,#f7f6f2);

    min-height:100vh;

    display:flex;

    justify-content:center;

    align-items:center;

    padding:20px;

}



.success-card{

    width:100%;

    max-width:470px;

    background:var(--white);

    border:1px solid var(--border);

    border-radius:28px;

    padding:45px 35px;

    text-align:center;

    box-shadow:var(--shadow);

    position:relative;

    overflow:hidden;

}



.success-card::before{


    content:"";

    position:absolute;

    width:220px;

    height:220px;

    border-radius:50%;

    background:rgba(23,79,54,.05);

    right:-80px;

    top:-80px;

}



.icon-wrapper{


    width:95px;

    height:95px;

    margin:auto;

    border-radius:50%;


    display:flex;

    align-items:center;

    justify-content:center;


    background:

    linear-gradient(
        135deg,
        var(--primary),
        var(--primary-dark)
    );


    box-shadow:

    0 12px 30px rgba(23,79,54,.25);


    position:relative;

    z-index:2;

}



.success-icon{


    font-size:46px;

    color:#fff;

}



h2{


    margin-top:25px;

    color:var(--primary-dark);

    font-size:30px;

    font-weight:800;

}



.subtext{


    margin-top:14px;

    color:var(--muted);

    line-height:1.8;

    font-size:15px;

}



.divider{


    height:1px;

    background:var(--border);

    margin:28px 0;

}



.redirect{


    display:flex;

    justify-content:center;

    align-items:center;

    gap:8px;

    margin-bottom:18px;

    color:var(--muted);

    font-size:14px;

}



.redirect i{

    color:var(--primary);

}



.btn-home{


    display:inline-flex;

    justify-content:center;

    align-items:center;

    gap:10px;


    width:100%;


    padding:14px;


    border-radius:14px;


    background:var(--primary);


    color:#fff;


    text-decoration:none;


    font-weight:700;


    transition:.3s;

}



.btn-home:hover{


    background:var(--primary-dark);


    color:#fff;


    transform:translateY(-3px);

}




@media(max-width:576px){


.success-card{

    padding:35px 24px;

    border-radius:22px;

}


h2{

    font-size:25px;

}


.icon-wrapper{

    width:80px;

    height:80px;

}


.success-icon{

    font-size:38px;

}


}


</style>


</head>



<body>



<div class="success-card">


    <div class="icon-wrapper">

        <i class="bi bi-check-lg success-icon"></i>

    </div>



    <h2>
        Order Confirmed
    </h2>



    <p class="subtext">

        Your order has been placed successfully.<br>

        We’re preparing it for delivery.

    </p>



    <div class="divider"></div>



    <div class="redirect">

        <i class="bi bi-clock"></i>

        Redirecting to home...

    </div>



    <a href="<c:url value='/home' />" class="btn-home">

        <i class="bi bi-house"></i>

        Go to Home

    </a>



</div>



<script>

setTimeout(function(){

    window.location.replace("<c:url value='/home' />");

},3500);


</script>



</body>

</html>