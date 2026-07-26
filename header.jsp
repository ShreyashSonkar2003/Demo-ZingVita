<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>

/* ===============================
   ZINGVITA PREMIUM NAVBAR
================================ */

:root{
    --zv-primary:#145c4a;
    --zv-dark:#0d4034;
    --zv-text:#16352d;
}



/* NAVBAR */

.zv-navbar{

    position:fixed;
    top:0;
    left:0;

    width:100%;
    z-index:1050;

    padding:14px 0;

    background:rgba(255,255,255,0.92)!important;

    backdrop-filter:blur(18px);
    -webkit-backdrop-filter:blur(18px);

    border-bottom:1px solid rgba(20,92,74,.08);

    transition:.3s ease;

}


.zv-navbar.scrolled{

    padding:9px 0;

    background:#fff!important;

    box-shadow:
    0 10px 30px rgba(0,0,0,.08);

}



/* BRAND */

.zv-brand{

    text-decoration:none!important;

    color:var(--zv-primary)!important;

    font-size:1.35rem;

    font-weight:800;

    letter-spacing:-.5px;

}



/* MENU */

.zv-nav{

    gap:5px;

}



.zv-link{

    position:relative;

    display:flex;

    align-items:center;

    gap:6px;

    padding:10px 15px!important;

    border-radius:12px;


    color:var(--zv-text)!important;

    font-weight:600;

    font-size:14px;

    transition:.25s;

}


.zv-link:hover{

    background:#f3faf6;

    color:var(--zv-primary)!important;

}



/* underline */

.zv-link::after{

    content:"";

    position:absolute;

    left:15px;

    right:15px;

    bottom:5px;

    height:2px;

    background:var(--zv-primary);

    transform:scaleX(0);

    transition:.25s;

}


.zv-link:hover::after{

    transform:scaleX(1);

}




/* CART */

.zv-cart{

    position:relative;

    display:flex;

    align-items:center;

}



.zv-badge{

    position:absolute;

    top:0;

    right:0;


    width:16px;

    height:16px;


    background:#e05252;

    color:white;


    border-radius:50%;


    font-size:9px;

    font-weight:700;


    display:flex;

    justify-content:center;

    align-items:center;

}



/* SIGN IN */

.zv-login{

    background:var(--zv-primary)!important;

    color:white!important;

    padding:11px 20px!important;

    border-radius:12px!important;


    box-shadow:
    0 8px 20px rgba(20,92,74,.2);

}



.zv-login:hover{

    background:var(--zv-dark)!important;

    color:white!important;

    transform:translateY(-2px);

}


.zv-login::after{

    display:none;

}



/* LOGOUT */

.logout-btn{

    background:none;

    border:none;

    cursor:pointer;

    font:inherit;

}



/* TOGGLER */

.zv-toggler{

    border:none!important;

}


.zv-toggler:focus{

    box-shadow:none!important;

}



/* ===============================
      MOBILE FIX
================================ */


@media(max-width:991px){


.zv-collapse{

    margin-top:15px;

    padding:10px;

    background:white;

    border-radius:18px;


    box-shadow:
    0 20px 50px rgba(0,0,0,.1);

}



.zv-nav{

    width:100%;

}



.zv-item{

    width:100%;

}



.zv-link{

    justify-content:center;

    padding:14px!important;

}



/* CART MOBILE FIX */

.zv-cart{

    justify-content:center;

}



.zv-cart .zv-badge{

    position:relative;

    top:auto;

    right:auto;


    margin-left:5px;


    width:18px;

    height:18px;


    font-size:10px;

}



/* LOGIN BUTTON */

.zv-login{

    width:100%;

    justify-content:center;

}



}

</style>

<nav class="navbar navbar-expand-lg zv-navbar">


<div class="container">



<!-- BRAND -->

<a class="zv-brand"
href="<c:url value='/home' />">

ZingVita

</a>





<!-- MOBILE BUTTON -->

<button class="navbar-toggler zv-toggler"
type="button"
data-bs-toggle="collapse"
data-bs-target="#navbarNav">

<i class="bi bi-list fs-3"></i>

</button>





<!-- MENU -->

<div class="collapse navbar-collapse zv-collapse"
id="navbarNav">


<ul class="navbar-nav ms-auto align-items-lg-center zv-nav">



<li class="nav-item zv-item">

<a class="nav-link zv-link"
href="<c:url value='/home' />">

Home

</a>

</li>




<li class="nav-item zv-item">

<a class="nav-link zv-link"
href="<c:url value='/product' />">

Products

</a>

</li>




<li class="nav-item zv-item">

<a class="nav-link zv-link"
href="<c:url value='/reviews' />">

Reviews

</a>

</li>




<li class="nav-item zv-item">

<a class="nav-link zv-link"
href="<c:url value='/contact' />">

Contact

</a>

</li>




<li class="nav-item zv-item">


<a class="nav-link zv-link zv-cart"
href="<c:url value='/cart' />">


<i class="bi bi-cart3"></i>

Cart


<span class="zv-badge">

0

</span>


</a>


</li>





<c:choose>


<c:when test="${not empty sessionScope.username}">


<li class="nav-item zv-item">


<a class="nav-link zv-link"
href="<c:url value='/profile' />">

<i class="bi bi-person-circle"></i>

Profile

</a>


</li>



<li class="nav-item zv-item">


<form action="<c:url value='/logout' />"
method="post">


<input type="hidden"
name="csrfToken"
value="${csrfToken}">


<button type="submit"
class="nav-link zv-link text-danger logout-btn">


<i class="bi bi-box-arrow-right"></i>

Logout


</button>


</form>


</li>



</c:when>




<c:otherwise>


<li class="nav-item zv-item">


<a class="nav-link zv-link zv-login"
href="<c:url value='/SignIn' />">


<i class="bi bi-person"></i>

Sign In


</a>


</li>


</c:otherwise>


</c:choose>



</ul>


</div>


</div>


</nav>





<script>

document.addEventListener("DOMContentLoaded",function(){


const navbar=document.querySelector(".zv-navbar");


window.addEventListener("scroll",function(){

navbar.classList.toggle(
"scrolled",
window.scrollY>10
);

});



const links=document.querySelectorAll(".zv-collapse .nav-link");

const menu=document.querySelector(".zv-collapse");


links.forEach(function(link){

link.addEventListener("click",function(){

if(menu.classList.contains("show")){

new bootstrap.Collapse(menu).hide();

}

});

});


});

</script>