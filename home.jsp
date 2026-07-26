<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
response.setHeader("Strict-Transport-Security", "max-age=31536000; includeSubDomains");
response.setHeader("Referrer-Policy", "strict-origin-when-cross-origin");
response.setHeader("Permissions-Policy", "geolocation=(), camera=()");
response.setHeader("X-Content-Type-Options", "nosniff");
response.setHeader("X-XSS-Protection", "1; mode=block");
response.setHeader("X-Frame-Options", "DENY");
response.setHeader("Content-Security-Policy",
"default-src 'self' https:; " +
"script-src 'self' https://cdn.jsdelivr.net 'unsafe-inline'; " +
"style-src 'self' https://cdn.jsdelivr.net https://fonts.googleapis.com 'unsafe-inline'; " +
"font-src https://fonts.gstatic.com https://cdn.jsdelivr.net; " +
"img-src 'self' data: https:;");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ZingVita | Premium Organic Moringa</title>

<!-- Fonts & Libraries -->
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@500;600;700;800&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css"/>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* =========================================================
   ZINGVITA MODERN DEEP GREEN DESIGN SYSTEM
========================================================= */

:root {
    --primary-dark: #0c3b2e;
    --primary: #124e3f;
    --primary-medium: #1b6b54;
    --primary-accent: #289675;
    
    --surface-green: #eef7f4;
    --surface-light: #f8faf9;
    --card-bg: #ffffff;
    
    --dark: #0f172a;
    --text-body: #475569;
    --muted: #64748b;
    --border: #e2e8f0;

    --shadow-sm: 0 2px 8px rgba(12, 59, 46, 0.04);
    --shadow-md: 0 8px 24px rgba(12, 59, 46, 0.07);
    --shadow-lg: 0 16px 36px rgba(12, 59, 46, 0.10);

    --radius-sm: 10px;
    --radius-md: 16px;
    --radius-lg: 24px;
    
    --transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
}

/* Base Styles */
* {
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {
    font-family: 'Inter', sans-serif;
    background-color: var(--surface-light);
    color: var(--text-body);
    overflow-x: hidden;
    -webkit-font-smoothing: antialiased;
}

h1, h2, h3, h4, h5, h6 {
    font-family: 'Plus Jakarta Sans', sans-serif;
    color: var(--primary-dark);
    letter-spacing: -0.02em;
}

section {
    scroll-margin-top: 90px;
}

/* Section Header Structure */
.section-header {
    text-align: center;
    max-width: 560px;
    margin: 0 auto 32px;
}

.section-badge {
    display: inline-block;
    background: rgba(18, 78, 63, 0.1);
    color: var(--primary-dark);
    padding: 5px 14px;
    border-radius: 50px;
    font-size: 0.75rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.8px;
    margin-bottom: 10px;
}

/* Global Buttons */
.btn-main {
    background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary-medium) 100%);
    color: #ffffff !important;
    border: none;
    border-radius: 50px;
    padding: 12px 28px;
    font-size: 0.92rem;
    font-weight: 700;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    box-shadow: 0 8px 20px rgba(12, 59, 46, 0.18);
    transition: var(--transition);
}

.btn-main:hover {
    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-accent) 100%);
    transform: translateY(-2px);
    box-shadow: 0 12px 24px rgba(12, 59, 46, 0.25);
    color: #ffffff;
}

/* =========================================================
   HERO SECTION
========================================================= */

.hero {
    padding: 120px 20px 50px; /* 120px clears fixed header cleanly */
    background: linear-gradient(180deg, #e3f2ed 0%, var(--surface-light) 100%);
    position: relative;
}

.hero-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 6px 14px;
    background: #ffffff;
    color: var(--primary-dark);
    border: 1px solid rgba(18, 78, 63, 0.15);
    border-radius: 50px;
    font-size: 0.78rem;
    font-weight: 700;
    margin-bottom: 14px;
    box-shadow: var(--shadow-sm);
}

.hero h1 {
    font-size: clamp(1.6rem, 3.8vw, 3rem);
    font-weight: 800;
    line-height: 1.2;
    margin-bottom: 12px;
    color: var(--primary-dark);
}

.hero p.lead-text {
    font-size: 0.9rem;
    color: var(--text-body);
    max-width: 480px;
    line-height: 1.55;
    margin-bottom: 18px;
}

/* 3 Ticks Forced Single Line */
.hero-features {
    display: flex;
    flex-wrap: nowrap;
    justify-content: flex-start;
    align-items: center;
    gap: 10px;
    margin-bottom: 22px;
    width: 100%;
    overflow-x: auto;
    scrollbar-width: none; /* Hide scrollbar Firefox */
}

.hero-features::-webkit-scrollbar {
    display: none; /* Hide scrollbar Chrome/Safari */
}

.hero-feature-item {
    display: flex;
    align-items: center;
    gap: 4px;
    font-size: 0.78rem;
    font-weight: 700;
    color: var(--primary-dark);
    white-space: nowrap;
    flex-shrink: 0;
}

.hero-feature-item i {
    color: var(--primary-accent);
    font-size: 0.9rem;
}

.hero-visual {
    position: relative;
    display: flex;
    justify-content: center;
    align-items: center;
    padding-top: 10px;
}

.hero-card-frame {
    background: #ffffff;
    border-radius: var(--radius-lg);
    padding: 20px;
    border: 1px solid rgba(18, 78, 63, 0.1);
    box-shadow: var(--shadow-lg);
    position: relative;
    width: 100%;
    max-width: 360px;
    text-align: center;
}

.hero-card-frame img {
    max-height: 300px;
    width: 100%;
    object-fit: contain;
    animation: float 4s ease-in-out infinite;
}

@keyframes float {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-8px); }
}

/* =========================================================
   PRODUCT SECTION
========================================================= */

.product-section {
    padding: 60px 20px;
}

.product-card {
    background: #ffffff;
    border-radius: var(--radius-lg);
    padding: 32px;
    border: 1px solid var(--border);
    box-shadow: var(--shadow-md);
}

.main-image {
    background: var(--surface-green);
    border-radius: var(--radius-md);
    padding: 24px;
    text-align: center;
    border: 1px solid rgba(18, 78, 63, 0.1);
}

.main-image img {
    max-height: 280px;
    width: 100%;
    object-fit: contain;
    transition: var(--transition);
}

.thumb-row {
    display: flex;
    gap: 10px;
    margin-top: 16px;
    justify-content: center;
}

.thumb-row img {
    width: 60px;
    height: 60px;
    object-fit: cover;
    border-radius: var(--radius-sm);
    cursor: pointer;
    background: #ffffff;
    padding: 4px;
    border: 2px solid var(--border);
    transition: var(--transition);
}

.thumb-row img.active,
.thumb-row img:hover {
    border-color: var(--primary-dark);
    transform: translateY(-2px);
    box-shadow: var(--shadow-sm);
}

/* Right Details */
.product-details h2 {
    font-size: 1.65rem;
    font-weight: 800;
    margin: 8px 0 4px;
}

.sub-text {
    color: var(--muted);
    font-size: 0.82rem;
    margin-bottom: 12px;
    font-weight: 500;
}

.rating-row {
    display: flex;
    align-items: center;
    gap: 8px;
    color: #d97706;
    font-size: 0.85rem;
    margin-bottom: 16px;
}

.rating-row span {
    color: var(--text-body);
    font-size: 0.8rem;
    font-weight: 600;
}

.price-box {
    display: flex;
    align-items: baseline;
    gap: 8px;
    margin-bottom: 16px;
}

.price {
    font-size: 1.85rem;
    font-weight: 800;
    color: var(--primary-dark);
}

.price-unit {
    color: var(--muted);
    font-size: 0.82rem;
    font-weight: 500;
}

.desc {
    color: var(--text-body);
    line-height: 1.55;
    font-size: 0.88rem;
    margin-bottom: 18px;
}

.benefit-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 8px;
    margin-bottom: 22px;
}

.benefit-item {
    background: var(--surface-green);
    border: 1px solid rgba(18, 78, 63, 0.08);
    padding: 9px 10px;
    border-radius: var(--radius-sm);
    font-size: 0.78rem;
    font-weight: 600;
    color: var(--primary-dark);
    display: flex;
    align-items: center;
    gap: 6px;
}

.benefit-item i {
    color: var(--primary-medium);
    font-size: 0.95rem;
}

.btn-cart {
    background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary-medium) 100%);
    color: #ffffff;
    border: none;
    border-radius: var(--radius-sm);
    padding: 13px 20px;
    font-weight: 700;
    font-size: 0.92rem;
    box-shadow: 0 8px 18px rgba(12, 59, 46, 0.18);
    transition: var(--transition);
}

.btn-cart:hover {
    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-accent) 100%);
    transform: translateY(-2px);
    box-shadow: 0 12px 24px rgba(12, 59, 46, 0.25);
    color: #ffffff;
}

.trust-row {
    display: flex;
    gap: 6px;
    flex-wrap: wrap;
    padding-top: 14px;
    border-top: 1px dashed var(--border);
    margin-top: 18px;
}

.trust-row span {
    background: var(--surface-light);
    border: 1px solid var(--border);
    padding: 5px 10px;
    border-radius: 50px;
    font-size: 0.72rem;
    font-weight: 600;
    color: var(--primary-dark);
    display: flex;
    align-items: center;
    gap: 5px;
}

.trust-row i {
    color: var(--primary-medium);
}

.trust-row span.clickable-trust {
    cursor: pointer;
    transition: var(--transition);
}

.trust-row span.clickable-trust:hover {
    background: var(--surface-green);
    border-color: var(--primary-medium);
}

/* =========================================================
   REVIEWS SECTION
========================================================= */

#reviews {
    padding: 60px 20px;
    background: #ffffff;
}

.review-card {
    background: var(--surface-light);
    border-radius: var(--radius-md);
    padding: 20px;
    min-height: 190px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    border: 1px solid var(--border);
    transition: var(--transition);
}

.review-card:hover {
    transform: translateY(-3px);
    box-shadow: var(--shadow-md);
    border-color: var(--primary-medium);
}

.swiper-pagination-bullet-active {
    background: var(--primary-dark) !important;
}

/* =========================================================
   CONTACT SECTION
========================================================= */

#contact {
    padding: 60px 20px;
    background: var(--surface-light);
}

.contact-info-card {
    background: var(--primary-dark);
    color: #ffffff;
    border-radius: var(--radius-md);
    padding: 24px;
    height: 100%;
}

.contact-info-card h5 {
    color: #ffffff;
}

.contact-info-card .info-item {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    margin-bottom: 18px;
}

.contact-info-card .info-icon {
    background: rgba(255, 255, 255, 0.1);
    width: 36px;
    height: 36px;
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1rem;
    color: #38c9a7;
    flex-shrink: 0;
}

.contact-form-card {
    background: #ffffff;
    border: 1px solid var(--border);
    border-radius: var(--radius-md);
    padding: 24px;
    box-shadow: var(--shadow-sm);
}

.form-control {
    border-radius: var(--radius-sm);
    padding: 9px 12px;
    border: 1px solid var(--border);
    font-size: 0.85rem;
}

.form-control:focus {
    border-color: var(--primary-medium);
    box-shadow: 0 0 0 3px rgba(18, 78, 63, 0.1);
}

/* =========================================================
   MOBILE & BREAKPOINT SPECIFIC OVERRIDES
========================================================= */

@media (max-width: 991px) {
    .hero {
        padding-top: 110px;
        padding-bottom: 36px;
        text-align: center;
    }

    .hero p.lead-text {
        margin-left: auto;
        margin-right: auto;
    }

    .hero-features {
        justify-content: center;
    }

    .hero-card-frame {
        margin: 0 auto;
        max-width: 320px;
    }
}

@media (max-width: 576px) {
    .hero {
        padding-top: 115px; /* Ensures header completely clears top badge */
        padding-left: 14px;
        padding-right: 14px;
    }

    .hero h1 {
        font-size: 1.55rem; /* Compact mobile title */
        margin-bottom: 10px;
    }

    .hero p.lead-text {
        font-size: 0.82rem;
        margin-bottom: 16px;
    }

    /* Strict single-row 3 ticks on narrow screens */
    .hero-features {
        gap: 6px;
        justify-content: center;
        margin-bottom: 18px;
    }

    .hero-feature-item {
        font-size: 0.68rem; /* Scaled down to fit on one line */
        gap: 3px;
    }

    .hero-feature-item i {
        font-size: 0.8rem;
    }

    .container {
        padding-left: 10px;
        padding-right: 10px;
    }

    .product-card {
        padding: 18px 14px;
    }

    .benefit-grid {
        grid-template-columns: 1fr 1fr;
    }

    .btn-cart {
        width: 100%;
    }

    .trust-row span {
        font-size: 0.7rem;
        padding: 4px 8px;
    }
}
</style>
</head>

<body>

<jsp:include page="/WEB-INF/views/header.jsp" />

<!-- ================= HERO SECTION ================= -->
<section id="home" class="hero">
    <div class="container">
        <div class="row align-items-center g-4">
            <div class="col-lg-6 text-lg-start text-center">
                <div class="hero-badge">
                    <i class="bi bi-patch-check-fill text-success"></i> 100% Organically Farmed
                </div>
                <h1>Pure Moringa Powder For Daily Vitality</h1>
                <p class="lead-text">Nourish your body with nutrient-dense, farm-fresh Moringa oleifera powder—shade-dried and finely ground to preserve peak potency.</p>
                
                <div class="hero-features">
                    <div class="hero-feature-item">
                        <i class="bi bi-check-circle-fill"></i> Rich in Antioxidants
                    </div>
                    <div class="hero-feature-item">
                        <i class="bi bi-check-circle-fill"></i> Zero Preservatives
                    </div>
                    <div class="hero-feature-item">
                        <i class="bi bi-check-circle-fill"></i> Lab Tested
                    </div>
                </div>

                <div class="pt-1">
                    <a href="#product" class="btn btn-main">
                        <i class="bi bi-bag-check"></i> Explore Product
                    </a>
                </div>
            </div>

            <div class="col-lg-6">
                <div class="hero-visual">
                    <div class="hero-card-frame">
                        <img src="<c:out value='${pageContext.request.contextPath}/assets/Moringa.png' />" 
                             alt="ZingVita Organic Moringa Jar" 
                             class="img-fluid">
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ================= PRODUCT SECTION ================= -->
<section class="product-section" id="product">
    <div class="container">
        
        <div class="section-header">
            <span class="section-badge">Signature Superfood</span>
            <h2 class="fw-bold">Premium ZingVita Moringa</h2>
        </div>

        <div class="product-card">
            <div class="row g-4 align-items-center">
                
                <!-- LEFT: GALLERY -->
                <div class="col-lg-6">
                    <div class="main-image">
                        <img id="currentMainImg" 
                             src="<c:out value='${pageContext.request.contextPath}/assets/Design8.png' />" 
                             alt="ZingVita Moringa Powder">
                    </div>
                    <div class="thumb-row">
                        <img src="<c:out value='${pageContext.request.contextPath}/assets/Design8.png' />" 
                             class="thumb-img active" 
                             onclick="switchImage(this)" 
                             alt="Product Packaging View 1">
                        <img src="<c:out value='${pageContext.request.contextPath}/assets/Moringa.png' />" 
                             class="thumb-img" 
                             onclick="switchImage(this)" 
                             alt="Product Packaging View 2">
                        <img src="<c:out value='${pageContext.request.contextPath}/assets/Bowl.jpg' />" 
                             class="thumb-img" 
                             onclick="switchImage(this)" 
                             alt="Product View 3">
                    </div>
                </div>

                <!-- RIGHT: DETAILS -->
                <div class="col-lg-6">
                    <div class="product-details">
                        <span class="badge bg-success bg-opacity-10 text-success fw-bold px-3 py-1 rounded-pill text-uppercase mb-2" style="font-size: 0.72rem;">In Stock • Direct From Farm</span>
                        <h2>ZingVita Moringa Powder</h2>
                        <p class="sub-text">100% Pure • Cold Processed • Retains Essential Nutrients</p>

                        <div class="rating-row">
                            <div>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                            </div>
                            <span>4.8 (256 Verified Reviews)</span>
                        </div>

                        <div class="price-box">
                            <span class="price">₹499</span>
                            <span class="price-unit">/ 250g Pack (Incl. Taxes)</span>
                        </div>

                        <p class="desc">
                            Packed with plant proteins, iron, and key amino acids. Naturally rejuvenates stamina, aids digestion, and strengthens daily immunity.
                        </p>

                        <div class="benefit-grid">
                            <div class="benefit-item"><i class="bi bi-shield-check"></i> Immunity Booster</div>
                            <div class="benefit-item"><i class="bi bi-tree"></i> Plant Protein</div>
                            <div class="benefit-item"><i class="bi bi-lightning-charge"></i> Natural Energy</div>
                            <div class="benefit-item"><i class="bi bi-heart-pulse"></i> Digestion Support</div>
                        </div>

                        <div>
                            <form action="<c:url value='/add-to-cart' />" method="post" class="w-100">
                                <input type="hidden" name="csrfToken" value="${csrfToken}">
                                <button type="submit" class="btn btn-cart w-100">
                                    <i class="bi bi-cart-plus me-2"></i> Add to Cart
                                </button>
                            </form>
                        </div>

                        <div class="trust-row">
                            <span><i class="bi bi-shield-lock"></i> Encrypted Checkout</span>
                            <span><i class="bi bi-truck"></i> Express Shipping</span>
                            <span><i class="bi bi-patch-check"></i> Quality Certified</span>
                            <span class="clickable-trust" data-bs-toggle="modal" data-bs-target="#returnPolicyModal">
                                <i class="bi bi-info-circle"></i> Non-Returnable
                            </span>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
</section>

<!-- ================= REVIEWS SECTION ================= -->
<section id="reviews">
    <div class="container">
        
        <div class="section-header">
            <span class="section-badge">Verified Feedback</span>
            <h2 class="fw-bold">Trusted By Health Enthusiasts</h2>
        </div>

        <div class="swiper mySwiper">
            <div class="swiper-wrapper">
                <div class="swiper-slide">
                    <div class="review-card">
                        <div>
                            <div class="text-warning mb-2" style="font-size: 0.85rem;"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i></div>
                            <p class="text-muted small">"I feel noticeably more energetic through the day. ZingVita Moringa replaced my morning sluggishness."</p>
                        </div>
                        <div class="pt-2 border-top">
                            <h6 class="fw-bold mb-0 text-dark small">Rahul Sharma</h6>
                            <small class="text-muted" style="font-size: 0.75rem;">Pune • Verified Buyer</small>
                        </div>
                    </div>
                </div>

                <div class="swiper-slide">
                    <div class="review-card">
                        <div>
                            <div class="text-warning mb-2" style="font-size: 0.85rem;"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i></div>
                            <p class="text-muted small">"Top quality! Mixing a spoonful into my daily morning smoothies has significantly helped digestion."</p>
                        </div>
                        <div class="pt-2 border-top">
                            <h6 class="fw-bold mb-0 text-dark small">Priya Mehta</h6>
                            <small class="text-muted" style="font-size: 0.75rem;">Mumbai • Verified Buyer</small>
                        </div>
                    </div>
                </div>

                <div class="swiper-slide">
                    <div class="review-card">
                        <div>
                            <div class="text-warning mb-2" style="font-size: 0.85rem;"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i></div>
                            <p class="text-muted small">"Genuine organic taste and rich dark green color. Great natural supplement for workout recovery."</p>
                        </div>
                        <div class="pt-2 border-top">
                            <h6 class="fw-bold mb-0 text-dark small">Amit Verma</h6>
                            <small class="text-muted" style="font-size: 0.75rem;">Delhi • Verified Buyer</small>
                        </div>
                    </div>
                </div>

                <div class="swiper-slide">
                    <div class="review-card">
                        <div>
                            <div class="text-warning mb-2" style="font-size: 0.85rem;"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i></div>
                            <p class="text-muted small">"Fresh aroma and excellent packaging. My everyday wellness routine is incomplete without this."</p>
                        </div>
                        <div class="pt-2 border-top">
                            <h6 class="fw-bold mb-0 text-dark small">Sneha Patil</h6>
                            <small class="text-muted" style="font-size: 0.75rem;">Nagpur • Verified Buyer</small>
                        </div>
                    </div>
                </div>
            </div>
            <div class="swiper-pagination mt-4"></div>
        </div>
    </div>
</section>

<!-- ================= CONTACT SECTION ================= -->
<section id="contact">
    <div class="container">
        
        <div class="section-header">
            <span class="section-badge">Customer Assistance</span>
            <h2 class="fw-bold">We Are Here To Help</h2>
        </div>

        <div class="row g-4 align-items-stretch flex-column-reverse flex-lg-row">
            <!-- LEFT: INFO CARD -->
            <div class="col-lg-5">
                <div class="contact-info-card">
                    <h5 class="fw-bold mb-4">Direct Communication</h5>
                    
                    <a href="tel:+917775061022" class="text-decoration-none text-white d-block">
                        <div class="info-item">
                            <div class="info-icon"><i class="bi bi-telephone-fill"></i></div>
                            <div>
                                <span class="d-block text-white-50 small">Customer Care</span>
                                <strong>+91 77750 61022</strong>
                            </div>
                        </div>
                    </a>

                    <a href="mailto:info.zingvita@gmail.com" class="text-decoration-none text-white d-block">
                        <div class="info-item">
                            <div class="info-icon"><i class="bi bi-envelope-fill"></i></div>
                            <div>
                                <span class="d-block text-white-50 small">Email Inquiry</span>
                                <strong>info.zingvita@gmail.com</strong>
                            </div>
                        </div>
                    </a>

                    <a href="https://www.google.com/maps/place/Washim,+Maharashtra" target="_blank" rel="noopener noreferrer" class="text-decoration-none text-white d-block">
                        <div class="info-item">
                            <div class="info-icon"><i class="bi bi-geo-alt-fill"></i></div>
                            <div>
                                <span class="d-block text-white-50 small">Location</span>
                                <strong>Washim, Maharashtra, India</strong>
                            </div>
                        </div>
                    </a>

                    <hr class="my-3 border-light opacity-25">
                    <p class="text-white-50 small mb-0">
                        <i class="bi bi-clock-history me-1 text-success"></i> Mon - Sat (9:00 AM - 6:00 PM IST)
                    </p>
                </div>
            </div>

            <!-- RIGHT: FORM CARD -->
            <div class="col-lg-7">
                <div class="contact-form-card">
                    <form id="contactForm" action="<c:url value='/contact' />" method="post">
                        <input type="hidden" name="csrfToken" value="${csrfToken}" />

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold text-dark mb-1">Full Name</label>
                                <input type="text" name="name" class="form-control" placeholder="e.g. John Doe" maxlength="50" pattern="[A-Za-z ]+" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold text-dark mb-1">Email Address</label>
                                <input type="email" name="email" class="form-control" placeholder="e.g. john@example.com" maxlength="100" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label small fw-semibold text-dark mb-1">Message</label>
                                <textarea name="message" class="form-control" rows="3" placeholder="How can we assist you with your order?" maxlength="500" required></textarea>
                            </div>
                            <div class="col-12">
                                <button type="submit" class="btn btn-main w-100 mt-1">
                                    <i class="bi bi-send-fill me-1"></i> Submit Inquiry
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>

<jsp:include page="/WEB-INF/views/footer.jsp" />

<!-- Toast Notification -->
<div class="toast-container position-fixed bottom-0 end-0 p-3">
    <div id="msgToast" class="toast align-items-center text-white bg-success border-0 shadow" role="alert">
        <div class="d-flex">
            <div class="toast-body" id="toastMsg">Message Sent Successfully!</div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
        </div>
    </div>
</div>

<!-- Return Policy Modal -->
<div class="modal fade" id="returnPolicyModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 rounded-4 shadow-lg">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-bold text-dark">Return & Safety Policy</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-muted small">
                <p><strong>Health & Safety Guidelines:</strong></p>
                <p>To comply with hygiene and safety standards for consumable products, all items are <b>non-returnable and non-refundable</b> once shipped.</p>
                <p class="mb-0">If your package arrives physically damaged or tampered with, please share proof with our support team within 24 hours of delivery for an immediate product replacement.</p>
            </div>
            <div class="modal-footer border-0 pt-0">
                <button type="button" class="btn btn-main py-2 px-4" data-bs-dismiss="modal">I Understand</button>
            </div>
        </div>
    </div>
</div>

<!-- JavaScript Dependencies -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>

<script>
// Thumbnail Image Switcher
function switchImage(thumbElement) {
    document.getElementById('currentMainImg').src = thumbElement.src;
    document.querySelectorAll('.thumb-img').forEach(img => img.classList.remove('active'));
    thumbElement.classList.add('active');
}

document.addEventListener("DOMContentLoaded", function () {
    // Contact Form Submission Handler
    const form = document.getElementById("contactForm");
    if(form) {
        form.onsubmit = function() {
            const btn = this.querySelector("button[type='submit']");
            btn.disabled = true;
            btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Submitting...';

            const toast = new bootstrap.Toast(document.getElementById("msgToast"));
            document.getElementById("toastMsg").innerText = "Message sent successfully!";
            toast.show();
        };
    }

    // Dynamic Scroll to Section Handler
    const section = "<c:out value='${section}' />";
    if(section) {
        const el = document.getElementById(section);
        if(el) {
            setTimeout(() => {
                el.scrollIntoView({ behavior: "smooth", block: "start" });
            }, 200);
        }
    }

    // Swiper Carousel Initialization
    new Swiper(".mySwiper", {
        slidesPerView: 1,
        spaceBetween: 16,
        loop: true,
        autoplay: {
            delay: 3500,
            disableOnInteraction: false,
        },
        pagination: {
            el: ".swiper-pagination",
            clickable: true,
        },
        breakpoints: {
            768: { slidesPerView: 2, spaceBetween: 20 },
            1024: { slidesPerView: 3, spaceBetween: 24 }
        }
    });
});
</script>

</body>
</html>