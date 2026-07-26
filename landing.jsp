<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
response.setHeader("X-Frame-Options", "DENY");
response.setHeader("X-Content-Type-Options", "nosniff");
response.setHeader("X-XSS-Protection", "1; mode=block");
response.setHeader("Cache-Control", "public, max-age=3600");
%>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ZingVita | Natural Wellness</title>

<!-- =====================================================
     CONTENT SECURITY POLICY
===================================================== -->

<meta http-equiv="Content-Security-Policy"
   content="default-src 'self';
            style-src 'self' https://fonts.googleapis.com https://cdn.jsdelivr.net 'unsafe-inline';
            font-src 'self' https://fonts.gstatic.com https://cdn.jsdelivr.net;
            script-src 'self' https://cdn.jsdelivr.net;
            img-src 'self' data:;">

<!-- =====================================================
     FONTS
===================================================== -->

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap"
      rel="stylesheet">

<!-- =====================================================
     BOOTSTRAP
===================================================== -->

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- =====================================================
     BOOTSTRAP ICONS
===================================================== -->

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
      rel="stylesheet">

<style>

/* =========================================================
   ZINGVITA PREMIUM WHITE DESIGN SYSTEM
========================================================= */

:root {

    --white: #ffffff;

    --background: #ffffff;

    --green: #237a4b;
    --green-dark: #155a35;
    --green-deep: #103f27;

    --green-light: #eef8e8;
    --green-soft: #f7fbf5;

    --lime: #a8d85b;

    --orange: #f4a261;

    --dark: #18352a;
    --text: #52665b;
    --muted: #7d8b84;

    --border: #e8eee9;

    --shadow-sm:
        0 8px 25px rgba(24, 53, 42, 0.055);

    --shadow-md:
        0 18px 45px rgba(24, 53, 42, 0.09);

    --shadow-lg:
        0 30px 70px rgba(24, 53, 42, 0.13);

    --radius-sm: 14px;
    --radius-md: 22px;
    --radius-lg: 32px;

    --transition: all 0.3s ease;
}


/* =========================================================
   GLOBAL
========================================================= */

* {
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {

    margin: 0;

    font-family: 'DM Sans', sans-serif;

    background: var(--background);

    color: var(--dark);

    overflow-x: hidden;

    -webkit-font-smoothing: antialiased;

    text-rendering: optimizeLegibility;
}

img {
    max-width: 100%;
    height: auto;
}

a {
    text-decoration: none;
    transition: var(--transition);
}


/* =========================================================
   NAVBAR
========================================================= */

.navbar {

    position: relative;

    z-index: 20;

    padding: 18px 0;

    background: rgba(255, 255, 255, 0.96);

    border-bottom: 1px solid var(--border);

    backdrop-filter: blur(14px);

    -webkit-backdrop-filter: blur(14px);
}

.navbar-brand {

    display: inline-flex;

    align-items: center;

    gap: 9px;

    color: var(--green) !important;

    font-family: 'Plus Jakarta Sans', sans-serif;

    font-size: 1.4rem;

    font-weight: 800;

    letter-spacing: -0.7px;
}

.logo-leaf {

    display: flex;

    align-items: center;

    justify-content: center;

    width: 37px;

    height: 37px;

    background: var(--green);

    color: var(--white);

    border-radius: 50% 50% 50% 8px;

    transform: rotate(-8deg);

    font-size: 1rem;
}

.logo-text {
    transform: translateY(1px);
}


/* =========================================================
   NAV BUTTON
========================================================= */

.btn-shop {

    display: inline-flex;

    align-items: center;

    justify-content: center;

    gap: 8px;

    padding: 11px 21px;

    background: var(--green);

    color: var(--white) !important;

    border-radius: 50px;

    font-size: 0.86rem;

    font-weight: 700;

    box-shadow:
        0 8px 20px rgba(35, 122, 75, 0.16);

    transition: var(--transition);
}

.btn-shop:hover {

    background: var(--green-dark);

    color: var(--white) !important;

    transform: translateY(-2px);

    box-shadow:
        0 13px 28px rgba(35, 122, 75, 0.23);
}


/* =========================================================
   HERO
========================================================= */

.hero {

    position: relative;

    padding: 85px 0 90px;

    background: var(--white);

    overflow: hidden;
}


/* Soft green background shape */

.hero::before {

    content: "";

    position: absolute;

    width: 600px;

    height: 600px;

    top: -220px;

    right: -180px;

    background: var(--green-soft);

    border-radius:
        55% 45% 60% 40% /
        45% 55% 45% 55%;

    transform: rotate(20deg);

    z-index: 0;
}


/* Small lime accent */

.hero::after {

    content: "";

    position: absolute;

    width: 100px;

    height: 100px;

    left: 5%;

    bottom: 30px;

    background: var(--green-light);

    border-radius: 50%;

    opacity: 0.7;

    z-index: 0;
}

.hero .container {

    position: relative;

    z-index: 2;
}


/* =========================================================
   HERO CONTENT
========================================================= */

.hero-content {

    max-width: 600px;

    padding-top: 25px;
}

.hero-badge {

    display: inline-flex;

    align-items: center;

    gap: 8px;

    padding: 8px 14px;

    margin-bottom: 22px;

    background: var(--green-light);

    color: var(--green);

    border: 1px solid rgba(35, 122, 75, 0.10);

    border-radius: 50px;

    font-size: 0.74rem;

    font-weight: 700;
}

.hero-badge i {

    font-size: 0.9rem;
}

.hero h1 {

    margin: 0 0 22px;

    font-family: 'Plus Jakarta Sans', sans-serif;

    font-size: clamp(
        2.7rem,
        5vw,
        4.6rem
    );

    line-height: 1.07;

    letter-spacing: -3px;

    font-weight: 800;

    color: var(--dark);
}

.hero h1 span {

    position: relative;

    color: var(--green);
}

.hero h1 span::after {

    content: "";

    position: absolute;

    left: 3px;

    right: 3px;

    bottom: -4px;

    height: 6px;

    background: var(--lime);

    border-radius: 50%;

    transform: rotate(-2deg);

    opacity: 0.8;

    z-index: -1;
}

.hero-description {

    max-width: 530px;

    margin-bottom: 30px;

    color: var(--text);

    font-size: 1.03rem;

    line-height: 1.8;
}


/* =========================================================
   HERO BUTTON
========================================================= */

.hero-primary-btn {

    display: inline-flex;

    align-items: center;

    justify-content: center;

    gap: 10px;

    padding: 14px 25px;

    background: var(--green);

    color: var(--white) !important;

    border-radius: 50px;

    font-size: 0.9rem;

    font-weight: 700;

    box-shadow:
        0 12px 25px rgba(35, 122, 75, 0.18);

    transition: var(--transition);
}

.hero-primary-btn:hover {

    background: var(--green-dark);

    color: var(--white) !important;

    transform: translateY(-3px);

    box-shadow:
        0 17px 32px rgba(35, 122, 75, 0.25);
}


/* =========================================================
   HERO VISUAL
========================================================= */

.hero-visual {

    position: relative;

    display: flex;

    align-items: center;

    justify-content: center;

    min-height: 500px;
}

.hero-circle {

    position: absolute;

    width: 460px;

    height: 460px;

    background:

        linear-gradient(
            145deg,
            #f1f9eb,
            #e4f3da
        );

    border-radius:
        55% 45% 50% 50% /
        48% 52% 45% 55%;

    transform: rotate(-12deg);

    box-shadow:

        inset 0 0 0 10px
        rgba(255,255,255,0.55),

        0 25px 60px
        rgba(35, 122, 75, 0.10);
}

.hero-product {

    position: relative;

    z-index: 2;

    width: 100%;

    max-width: 520px;

    max-height: 500px;

    object-fit: contain;

    filter:
        drop-shadow(
            0 25px 25px
            rgba(24, 53, 42, 0.15)
        );

    transition: var(--transition);
}

.hero-visual:hover .hero-product {

    transform:
        translateY(-8px)
        scale(1.02);
}


/* =========================================================
   FLOATING BADGES
========================================================= */

.floating-label {

    position: absolute;

    z-index: 5;

    display: flex;

    align-items: center;

    gap: 8px;

    padding: 11px 15px;

    background: var(--white);

    border: 1px solid var(--border);

    border-radius: 50px;

    color: var(--dark);

    font-size: 0.74rem;

    font-weight: 700;

    box-shadow: var(--shadow-md);

    animation: floatBadge 4s ease-in-out infinite;
}

.floating-label i {

    color: var(--green);

    font-size: 1rem;
}

.label-one {

    top: 65px;

    right: 5px;
}

.label-two {

    bottom: 60px;

    left: 5px;

    animation-delay: 1.5s;
}

@keyframes floatBadge {

    0%,
    100% {
        transform: translateY(0);
    }

    50% {
        transform: translateY(-8px);
    }
}


/* =========================================================
   TRUST SECTION
========================================================= */

.trust-section {

    position: relative;

    z-index: 5;

    background: var(--white);

    padding-bottom: 25px;
}

.trust-wrapper {

    padding: 20px 25px;

    background: var(--white);

    border: 1px solid var(--border);

    border-radius: var(--radius-md);

    box-shadow: var(--shadow-sm);
}

.trust-item {

    display: flex;

    align-items: center;

    justify-content: center;

    gap: 11px;

    min-height: 52px;
}

.trust-icon {

    display: flex;

    align-items: center;

    justify-content: center;

    width: 42px;

    height: 42px;

    flex-shrink: 0;

    background: var(--green-light);

    color: var(--green);

    border-radius: 13px;

    font-size: 1.05rem;
}

.trust-item p {

    margin: 0;

    color: var(--dark);

    font-size: 0.82rem;

    font-weight: 700;
}

.trust-item small {

    display: block;

    margin-top: 2px;

    color: var(--muted);

    font-size: 0.68rem;
}


/* =========================================================
   BENEFITS SECTION
========================================================= */

.benefits {

    padding: 100px 0;

    background: var(--green-soft);
}

.section-tag {

    display: inline-block;

    margin-bottom: 12px;

    color: var(--green);

    font-size: 0.74rem;

    font-weight: 800;

    letter-spacing: 1.2px;

    text-transform: uppercase;
}

.section-title {

    margin-bottom: 15px;

    font-family: 'Plus Jakarta Sans', sans-serif;

    font-size: clamp(
        2rem,
        4vw,
        3rem
    );

    font-weight: 800;

    letter-spacing: -1.5px;
}

.section-description {

    max-width: 590px;

    margin: 0 auto 50px;

    color: var(--muted);

    line-height: 1.8;
}


/* =========================================================
   BENEFIT CARDS
========================================================= */

.benefit-card {

    position: relative;

    height: 100%;

    padding: 34px 30px;

    background: var(--white);

    border: 1px solid var(--border);

    border-radius: var(--radius-md);

    text-align: left;

    overflow: hidden;

    transition: var(--transition);
}

.benefit-card:hover {

    transform: translateY(-7px);

    border-color:
        rgba(35, 122, 75, 0.18);

    box-shadow: var(--shadow-md);
}

.benefit-number {

    position: absolute;

    top: 12px;

    right: 20px;

    color:
        rgba(35, 122, 75, 0.07);

    font-family: 'Plus Jakarta Sans', sans-serif;

    font-size: 3.2rem;

    font-weight: 800;
}

.benefit-icon {

    display: flex;

    align-items: center;

    justify-content: center;

    width: 60px;

    height: 60px;

    margin-bottom: 24px;

    background: var(--green-light);

    color: var(--green);

    border-radius: 18px;

    font-size: 1.5rem;
}

.benefit-card h4 {

    margin-bottom: 12px;

    font-family: 'Plus Jakarta Sans', sans-serif;

    font-size: 1.1rem;

    font-weight: 700;
}

.benefit-card p {

    margin: 0;

    color: var(--text);

    font-size: 0.87rem;

    line-height: 1.75;
}


/* =========================================================
   CTA
========================================================= */

.cta-section {

    padding: 90px 0;

    background: var(--white);
}

.cta {

    position: relative;

    padding: 75px 35px;

    background:

        radial-gradient(
            circle at 90% 10%,
            rgba(168, 216, 91, 0.25),
            transparent 25%
        ),

        linear-gradient(
            135deg,
            var(--green),
            var(--green-dark)
        );

    color: var(--white);

    text-align: center;

    border-radius: var(--radius-lg);

    overflow: hidden;

    box-shadow:
        0 25px 60px
        rgba(35, 122, 75, 0.20);
}

.cta::before {

    content: "";

    position: absolute;

    width: 250px;

    height: 250px;

    left: -100px;

    bottom: -150px;

    border: 40px solid
        rgba(255,255,255,0.06);

    border-radius: 50%;
}

.cta-content {

    position: relative;

    z-index: 2;
}

.cta h2 {

    margin-bottom: 14px;

    font-family: 'Plus Jakarta Sans', sans-serif;

    font-size: clamp(
        1.8rem,
        4vw,
        2.8rem
    );

    font-weight: 800;

    letter-spacing: -1px;
}

.cta p {

    max-width: 550px;

    margin: 0 auto 25px;

    color:
        rgba(255,255,255,0.80);

    line-height: 1.7;
}

.cta-button {

    display: inline-flex;

    align-items: center;

    gap: 9px;

    padding: 14px 27px;

    background: var(--white);

    color: var(--green) !important;

    border-radius: 50px;

    font-weight: 700;

    transition: var(--transition);
}

.cta-button:hover {

    color: var(--green-dark) !important;

    transform: translateY(-3px);

    box-shadow:
        0 12px 25px
        rgba(0,0,0,0.15);
}


/* =========================================================
   FOOTER
========================================================= */

footer {

    padding: 55px 0 30px;

    background: var(--green-deep);

    color: #9daf a5;
}

.footer-brand {

    display: inline-flex;

    align-items: center;

    gap: 8px;

    margin-bottom: 12px;

    color: var(--white);

    font-family: 'Plus Jakarta Sans', sans-serif;

    font-size: 1.2rem;

    font-weight: 800;
}

.footer-description {

    max-width: 370px;

    margin: 0;

    color: #91a79b;

    font-size: 0.84rem;

    line-height: 1.7;
}

.instagram-link {

    display: inline-flex;

    align-items: center;

    gap: 8px;

    padding: 10px 16px;

    color: #d8e4de;

    border: 1px solid
        rgba(255,255,255,0.12);

    border-radius: 50px;

    font-size: 0.8rem;

    font-weight: 600;
}

.instagram-link:hover {

    color: var(--white);

    background:
        rgba(255,255,255,0.08);

    transform: translateY(-2px);
}

.footer-bottom {

    margin-top: 40px;

    padding-top: 25px;

    border-top: 1px solid
        rgba(255,255,255,0.08);

    color: #71877a;

    font-size: 0.74rem;
}


/* =========================================================
   TABLET
========================================================= */

@media (max-width: 991.98px) {

    .hero {

        padding-top: 65px;

        padding-bottom: 75px;
    }

    .hero-content {

        padding-top: 0;
    }

    .hero-visual {

        min-height: 430px;
    }

    .hero-circle {

        width: 390px;

        height: 390px;
    }

    .hero-product {

        max-width: 450px;
    }

    .label-one {

        right: 0;
    }

    .label-two {

        left: 0;
    }
}


/* =========================================================
   MOBILE
========================================================= */

@media (max-width: 767.98px) {

    .navbar {

        padding: 14px 0;
    }

    .navbar-brand {

        font-size: 1.18rem;
    }

    .logo-leaf {

        width: 33px;

        height: 33px;
    }

    .btn-shop {

        padding: 9px 16px;

        font-size: 0.76rem;
    }

    .hero {

        padding: 50px 0 60px;

        text-align: center;
    }

    .hero::before {

        width: 400px;

        height: 400px;

        top: 300px;

        right: -180px;
    }

    .hero-content {

        max-width: 100%;

        padding-top: 0;
    }

    .hero-badge {

        margin-bottom: 18px;
    }

    .hero h1 {

        font-size: clamp(
            2.2rem,
            10vw,
            3.2rem
        );

        letter-spacing: -1.7px;
    }

    .hero h1 span::after {

        height: 5px;
    }

    .hero-description {

        margin-right: auto;

        margin-left: auto;

        font-size: 0.92rem;
    }

    .hero-primary-btn {

        padding: 13px 22px;
    }

    .hero-visual {

        min-height: 330px;

        margin-top: 15px;
    }

    .hero-circle {

        width: 280px;

        height: 280px;
    }

    .hero-product {

        max-width: 340px;
    }

    .floating-label {

        padding: 9px 12px;

        font-size: 0.66rem;
    }

    .label-one {

        top: 30px;

        right: 0;
    }

    .label-two {

        bottom: 25px;

        left: 0;
    }

    .trust-wrapper {

        padding: 15px 10px;
    }

    .trust-item {

        flex-direction: column;

        gap: 6px;

        padding: 8px 2px;
    }

    .trust-icon {

        width: 37px;

        height: 37px;

        font-size: 0.9rem;
    }

    .trust-item p {

        font-size: 0.68rem;
    }

    .trust-item small {

        display: none;
    }

    .benefits {

        padding: 75px 0;
    }

    .section-description {

        margin-bottom: 38px;
    }

    .benefit-card {

        padding: 30px 24px;
    }

    .cta-section {

        padding: 65px 0;
    }

    .cta {

        padding: 55px 22px;

        border-radius: 25px;
    }

    footer {

        text-align: center;
    }

    .footer-description {

        margin: 0 auto;
    }

    .footer-social {

        margin-top: 15px;

        text-align: center !important;
    }
}


/* =========================================================
   SMALL MOBILE
========================================================= */

@media (max-width: 420px) {

    .container {

        padding-left: 18px;

        padding-right: 18px;
    }

    .navbar-brand {

        font-size: 1.05rem;
    }

    .btn-shop {

        padding: 8px 14px;
    }

    .hero {

        padding-top: 38px;
    }

    .hero h1 {

        font-size: 2.1rem;

        letter-spacing: -1.1px;
    }

    .hero-description {

        font-size: 0.87rem;
    }

    .hero-primary-btn {

        width: 100%;

        max-width: 240px;
    }

    .hero-visual {

        min-height: 285px;
    }

    .hero-circle {

        width: 235px;

        height: 235px;
    }

    .hero-product {

        max-width: 290px;
    }

    .floating-label {

        font-size: 0.6rem;
    }

    .label-one {

        right: -5px;
    }

    .label-two {

        left: -5px;
    }

    .trust-item p {

        font-size: 0.63rem;
    }

    .benefits {

        padding: 60px 0;
    }
}


/* =========================================================
   REDUCED MOTION
========================================================= */

@media (prefers-reduced-motion: reduce) {

    *,
    *::before,
    *::after {

        scroll-behavior: auto !important;

        animation-duration: 0.01ms !important;

        animation-iteration-count: 1 !important;

        transition-duration: 0.01ms !important;
    }
}

</style>

</head>

<body>

<!-- =====================================================
     NAVBAR
===================================================== -->

<nav class="navbar">

<div class="container">

    <div class="d-flex align-items-center justify-content-between">

        <a class="navbar-brand"
           href="#"
           aria-label="ZingVita Home">

            <span class="logo-leaf">

                <i class="bi bi-leaf-fill"></i>

            </span>

            <span class="logo-text">

                ZingVita

            </span>

        </a>


        <a href="<c:url value='/home' />"
           class="btn-shop">

            Shop Now

            <i class="bi bi-arrow-right"></i>

        </a>

    </div>

</div>

</nav>

<!-- =====================================================
     HERO
===================================================== -->

<section class="hero">


<div class="container">

    <div class="row align-items-center g-5">


        <!-- HERO CONTENT -->

        <div class="col-lg-6">

            <div class="hero-content">


                <div class="hero-badge">

                    <i class="bi bi-stars"></i>

                    Pure. Natural. Energizing.

                </div>


                <h1>

                    Nourish Your Body.
                    <br>

                    <span>Energize Your Life.</span>

                </h1>


                <p class="hero-description">

                    Discover the natural goodness of premium
                    moringa powder and make wellness a simple,
                    refreshing part of your everyday routine.

                </p>


                <a href="<c:url value='/home' />"
                   class="hero-primary-btn">

                    Explore Products

                    <i class="bi bi-arrow-right"></i>

                </a>


            </div>

        </div>



        <!-- HERO IMAGE -->

        <div class="col-lg-6">

            <div class="hero-visual">


                <div class="hero-circle"></div>


                <img src="<c:url value='/assets/Moringa.png' />"
                     class="hero-product"
                     alt="ZingVita Premium Moringa">


                <div class="floating-label label-one">

                    <i class="bi bi-patch-check-fill"></i>

                    Quality Assured

                </div>


                <div class="floating-label label-two">

                    <i class="bi bi-leaf-fill"></i>

                    100% Natural

                </div>


            </div>

        </div>


    </div>

</div>


</section>

<!-- =====================================================
     TRUST SECTION
===================================================== -->

<section class="trust-section">


<div class="container">

    <div class="trust-wrapper">

        <div class="row g-3">


            <div class="col-6 col-md-3">

                <div class="trust-item">

                    <div class="trust-icon">

                        <i class="bi bi-leaf-fill"></i>

                    </div>

                    <div>

                        <p>Natural</p>

                        <small>Pure ingredients</small>

                    </div>

                </div>

            </div>


            <div class="col-6 col-md-3">

                <div class="trust-item">

                    <div class="trust-icon">

                        <i class="bi bi-patch-check-fill"></i>

                    </div>

                    <div>

                        <p>Quality</p>

                        <small>Carefully selected</small>

                    </div>

                </div>

            </div>


            <div class="col-6 col-md-3">

                <div class="trust-item">

                    <div class="trust-icon">

                        <i class="bi bi-truck"></i>

                    </div>

                    <div>

                        <p>Fast Delivery</p>

                        <small>At your doorstep</small>

                    </div>

                </div>

            </div>


            <div class="col-6 col-md-3">

                <div class="trust-item">

                    <div class="trust-icon">

                        <i class="bi bi-heart-fill"></i>

                    </div>

                    <div>

                        <p>Trusted</p>

                        <small>Made with care</small>

                    </div>

                </div>

            </div>


        </div>

    </div>

</div>


</section>

<!-- =====================================================
     BENEFITS
===================================================== -->

<section class="benefits">


<div class="container text-center">


    <span class="section-tag">

        The ZingVita Difference

    </span>


    <h2 class="section-title">

        Goodness You Can Feel

    </h2>


    <p class="section-description">

        Bring simple, natural wellness into your daily
        routine with premium moringa made for modern living.

    </p>


    <div class="row g-4">


        <div class="col-md-4">

            <div class="benefit-card">

                <span class="benefit-number">
                    01
                </span>


                <div class="benefit-icon">

                    <i class="bi bi-tree-fill"></i>

                </div>


                <h4>

                    Pure by Nature

                </h4>


                <p>

                    Enjoy the goodness of naturally sourced
                    moringa with a simple approach to everyday
                    wellness.

                </p>

            </div>

        </div>



        <div class="col-md-4">

            <div class="benefit-card">

                <span class="benefit-number">
                    02
                </span>


                <div class="benefit-icon">

                    <i class="bi bi-lightning-charge-fill"></i>

                </div>


                <h4>

                    Natural Vitality

                </h4>


                <p>

                    Add a nutritious boost to your routine
                    and keep your lifestyle active, fresh,
                    and energetic.

                </p>

            </div>

        </div>



        <div class="col-md-4">

            <div class="benefit-card">

                <span class="benefit-number">
                    03
                </span>


                <div class="benefit-icon">

                    <i class="bi bi-heart-pulse-fill"></i>

                </div>


                <h4>

                    Everyday Wellness

                </h4>


                <p>

                    Make mindful choices every day and build
                    simple habits that support your journey
                    toward a healthier lifestyle.

                </p>

            </div>

        </div>


    </div>

</div>


</section>

<!-- =====================================================
     CTA
===================================================== -->

<section class="cta-section">


<div class="container">

    <div class="cta">

        <div class="cta-content">


            <h2>

                Your Daily Dose of Nature 🌿

            </h2>


            <p>

                Start your wellness journey with ZingVita
                and discover the goodness of premium moringa.

            </p>


            <a href="<c:url value='/home' />"
               class="cta-button">

                Shop Now

                <i class="bi bi-arrow-right"></i>

            </a>


        </div>

    </div>

</div>


</section>

<!-- =====================================================
     FOOTER
===================================================== -->

<footer>


<div class="container">


    <div class="row align-items-center g-4">


        <div class="col-md-7">

            <div class="footer-brand">

                <i class="bi bi-leaf-fill"></i>

                ZingVita

            </div>


            <p class="footer-description">

                Natural wellness for a healthier,
                happier, and more energetic everyday life.

            </p>

        </div>


        <div class="col-md-5 text-md-end footer-social">

            <a href="https://www.instagram.com/zingvita_official/"
               class="instagram-link"
               aria-label="Visit ZingVita on Instagram">

                <i class="bi bi-instagram"></i>

                Follow us on Instagram

            </a>

        </div>


    </div>


    <div class="footer-bottom text-center">

        © 2026 ZingVita. All rights reserved.

    </div>


</div>

</footer>

</body>

</html>
