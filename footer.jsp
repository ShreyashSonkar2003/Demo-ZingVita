<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>

/* =========================================================
   ZINGVITA FOOTER
   Fresh Natural Premium Theme
   Matches Home Page
========================================================= */

:root{
    --zv-primary:#1f7a63;
    --zv-primary-light:#38a889;
    --zv-footer:#073b2f;
    --zv-footer-dark:#052d24;
    --zv-footer-card:#0b493a;
    --zv-footer-text:#d8ebe5;
    --zv-footer-muted:#9bbab0;
    --zv-white:#ffffff;
}

/* =========================================================
   FOOTER BASE
========================================================= */

.zv-footer{
    position:relative;
    background:
        radial-gradient(
            circle at 10% 0%,
            rgba(56,168,137,0.12),
            transparent 32%
        ),
        radial-gradient(
            circle at 90% 100%,
            rgba(31,122,99,0.14),
            transparent 35%
        ),
        linear-gradient(
            135deg,
            var(--zv-footer),
            var(--zv-footer-dark)
        );

    color:var(--zv-footer-text);
    padding:70px 0 22px;
    overflow:hidden;
}

/* subtle top line */

.zv-footer::before{
    content:"";
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:3px;
    background:linear-gradient(
        90deg,
        transparent,
        var(--zv-primary-light),
        transparent
    );
    opacity:0.7;
}

/* =========================================================
   FOOTER CONTAINER
========================================================= */

.zv-footer-inner{
    position:relative;
    z-index:2;
}

/* =========================================================
   BRAND SECTION
========================================================= */

.zv-footer-brand{
    margin-bottom:25px;
}

.zv-footer-brand-name{
    display:inline-flex;
    align-items:center;
    gap:8px;

    color:var(--zv-white);
    font-size:25px;
    font-weight:800;
    letter-spacing:-0.5px;

    margin-bottom:16px;
}

.zv-footer-brand-name span{
    color:#5ed3ae;
}

.zv-footer-description{
    max-width:360px;
    color:var(--zv-footer-muted);
    font-size:14px;
    line-height:1.8;
    margin-bottom:24px;
}

/* =========================================================
   FOOTER HEADINGS
========================================================= */

.zv-footer h6{
    color:var(--zv-white);
    font-size:15px;
    font-weight:700;
    margin-bottom:22px;
    letter-spacing:0.2px;
}

.zv-footer h6::after{
    content:"";
    display:block;
    width:28px;
    height:2px;
    background:var(--zv-primary-light);
    border-radius:10px;
    margin-top:9px;
}

/* =========================================================
   FOOTER LINKS
========================================================= */

.zv-footer ul{
    padding:0;
    margin:0;
    list-style:none;
}

.zv-footer li{
    margin-bottom:11px;
}

.zv-footer a{
    color:var(--zv-footer-muted);
    text-decoration:none;
    font-size:14px;
    transition:all 0.25s ease;
}

.zv-footer a:hover{
    color:#ffffff;
    transform:translateX(4px);
}

/* =========================================================
   SUPPORT SECTION
========================================================= */

.zv-support-item{
    display:flex;
    align-items:center;
    gap:12px;
    margin-bottom:16px;
}

.zv-support-icon{
    width:38px;
    height:38px;

    display:flex;
    align-items:center;
    justify-content:center;

    flex-shrink:0;

    border-radius:11px;

    background:rgba(56,168,137,0.12);
    border:1px solid rgba(94,211,174,0.12);

    color:#5ed3ae;
    font-size:15px;
}

.zv-support-content{
    display:flex;
    flex-direction:column;
    gap:3px;
}

.zv-support-label{
    color:#7fa69a;
    font-size:11px;
}

.zv-support-content a{
    color:#d8ebe5;
    font-size:13px;
}

/* =========================================================
   WHY ZINGVITA
========================================================= */

.zv-feature-list li{
    display:flex;
    align-items:center;
    gap:10px;
    color:var(--zv-footer-muted);
    font-size:14px;
    margin-bottom:13px;
}

.zv-feature-list i{
    color:#5ed3ae;
    font-size:14px;
}

/* =========================================================
   SOCIAL ICONS
========================================================= */

.zv-social{
    display:flex;
    align-items:center;
    gap:10px;
    margin-top:25px;
}

.zv-social a{
    width:40px;
    height:40px;

    display:flex;
    align-items:center;
    justify-content:center;

    border-radius:12px;

    background:rgba(255,255,255,0.06);
    border:1px solid rgba(255,255,255,0.08);

    color:#c8e3da;

    font-size:16px;

    transition:all 0.25s ease;
}

.zv-social a:hover{
    background:var(--zv-primary);
    border-color:var(--zv-primary);
    color:#ffffff;
    transform:translateY(-3px);
}

/* =========================================================
   COPYRIGHT AREA
========================================================= */

.zv-footer-bottom{
    margin-top:45px;
    padding-top:20px;

    border-top:1px solid rgba(255,255,255,0.08);

    display:flex;
    align-items:center;
    justify-content:space-between;
    gap:20px;
}

.zv-footer-bottom p{
    margin:0;
    color:#78998f;
    font-size:12px;
}

.zv-footer-love{
    color:#78998f;
    font-size:12px;
}

.zv-footer-love span{
    color:#5ed3ae;
}

/* =========================================================
   TABLET
========================================================= */

@media(max-width:991px){

    .zv-footer{
        padding:60px 0 22px;
    }

    .zv-footer-description{
        max-width:100%;
    }

    .zv-footer-bottom{
        margin-top:35px;
    }

}

/* =========================================================
   MOBILE
========================================================= */

@media(max-width:767px){

    .zv-footer{
        padding:50px 24px 20px;
    }

    .zv-footer .container{
        padding:0;
    }

    /* Brand */

    .zv-footer-brand{
        margin-bottom:35px;
    }

    .zv-footer-brand-name{
        font-size:23px;
        margin-bottom:13px;
    }

    .zv-footer-description{
        font-size:13px;
        line-height:1.7;
        max-width:330px;
        margin-bottom:20px;
    }

    /* Columns */

    .zv-footer-column{
        margin-bottom:32px;
    }

    .zv-footer h6{
        margin-bottom:18px;
    }

    /* Links */

    .zv-footer li{
        margin-bottom:10px;
    }

    .zv-footer a{
        font-size:13px;
    }

    /* Support */

    .zv-support-item{
        justify-content:flex-start;
        margin-bottom:14px;
    }

    /* Features */

    .zv-feature-list li{
        font-size:13px;
        margin-bottom:11px;
    }

    /* Social */

    .zv-social{
        margin-top:20px;
    }

    /* Bottom */

    .zv-footer-bottom{
        flex-direction:column;
        align-items:center;
        text-align:center;
        gap:8px;
        margin-top:10px;
        padding-top:20px;
    }

    .zv-footer-bottom p,
    .zv-footer-love{
        font-size:11px;
    }

}

/* =========================================================
   VERY SMALL MOBILE
========================================================= */

@media(max-width:380px){

    .zv-footer{
        padding-left:20px;
        padding-right:20px;
    }

    .zv-footer-brand-name{
        font-size:21px;
    }

    .zv-footer-description{
        font-size:12px;
    }

}

</style>


<!-- =========================================================
     FOOTER
========================================================= -->

<footer class="zv-footer">

<div class="container zv-footer-inner">

<div class="row g-4">


<!-- =====================================================
     BRAND
===================================================== -->

<div class="col-lg-4 col-md-6 zv-footer-column">

<div class="zv-footer-brand">

<div class="zv-footer-brand-name">
    <span>🌿</span>
    ZingVita
</div>

<p class="zv-footer-description">
Pure Moringa Powder and wellness products.
Sustainably sourced, naturally made, and designed
for a healthier and more energetic lifestyle.
</p>

<div class="zv-social">

<a href="https://www.instagram.com/zingvita_official/"
   aria-label="Instagram"
   target="_blank"
   rel="noopener noreferrer">

<i class="bi bi-instagram"></i>

</a>

<a href="mailto:info.zingvita@gmail.com"
   aria-label="Email">

<i class="bi bi-envelope"></i>

</a>

</div>

</div>

</div>


<!-- =====================================================
     QUICK LINKS
===================================================== -->

<div class="col-lg-2 col-md-6 zv-footer-column">

<h6>Explore</h6>

<ul>

<li>
<a href="<c:url value='/home' />">
Home
</a>
</li>

<li>
<a href="<c:url value='/product' />">
Products
</a>
</li>

<li>
<a href="<c:url value='/reviews' />">
Reviews
</a>
</li>

<li>
<a href="#"
   data-bs-toggle="modal"
   data-bs-target="#returnPolicyModal">
Return & Refund Policy
</a>
</li>

<li>
<a href="<c:url value='/contact' />">
Contact
</a>
</li>

</ul>

</div>


<!-- =====================================================
     SUPPORT
===================================================== -->

<div class="col-lg-3 col-md-6 zv-footer-column">

<h6>Need Help?</h6>


<div class="zv-support-item">

<div class="zv-support-icon">
<i class="bi bi-envelope"></i>
</div>

<div class="zv-support-content">

<span class="zv-support-label">
Email us
</span>

<a href="mailto:info.zingvita@gmail.com">
info.zingvita@gmail.com
</a>

</div>

</div>


<div class="zv-support-item">

<div class="zv-support-icon">
<i class="bi bi-telephone"></i>
</div>

<div class="zv-support-content">

<span class="zv-support-label">
Call us
</span>

<a href="tel:+917775061022">
+91 77750 61022
</a>

</div>

</div>

</div>


<!-- =====================================================
     WHY ZINGVITA
===================================================== -->

<div class="col-lg-3 col-md-6 zv-footer-column">

<h6>Why ZingVita?</h6>

<ul class="zv-feature-list">

<li>
<i class="bi bi-check-circle-fill"></i>
<span>100% Organic</span>
</li>

<li>
<i class="bi bi-check-circle-fill"></i>
<span>Made in India 🇮🇳</span>
</li>

<li>
<i class="bi bi-check-circle-fill"></i>
<span>Sustainable Farming</span>
</li>

<li>
<i class="bi bi-check-circle-fill"></i>
<span>Eco Packaging</span>
</li>

<li>
<i class="bi bi-check-circle-fill"></i>
<span>Trusted Brand</span>
</li>

</ul>

</div>

</div>


<!-- =====================================================
     FOOTER BOTTOM
===================================================== -->

<div class="zv-footer-bottom">

<p>
© 2026 ZingVita. All Rights Reserved.
</p>

<div class="zv-footer-love">
Designed with <span>♥</span> for a healthier life
</div>

</div>

</div>

</footer>