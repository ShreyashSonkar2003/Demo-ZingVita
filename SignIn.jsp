<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ZingVita | Sign In</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap"
      rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css"
      rel="stylesheet">


<style>

/* =========================================================
   ZINGVITA SIGN IN
   PREMIUM NATURAL GREEN DESIGN
========================================================= */

:root{

    --primary:#1f7a63;
    --primary-dark:#145c4b;
    --primary-deep:#0d4f3e;

    --accent:#38c9a7;

    --bg:#f5fbf8;
    --bg-soft:#edf8f3;

    --dark:#10231d;
    --text:#334e45;
    --muted:#71817b;

    --border:#dfeae5;

    --white:#ffffff;
}


/* =========================================================
   RESET
========================================================= */

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}


html{
    scroll-behavior:smooth;
}


body{

    font-family:'Inter',sans-serif;

    min-height:100vh;

    background:
    radial-gradient(
        circle at top left,
        rgba(56,201,167,0.12),
        transparent 35%
    ),
    linear-gradient(
        135deg,
        #f7fcfa,
        #edf8f3
    );

    color:var(--dark);

    overflow-x:hidden;
}


/* =========================================================
   TOP BAR (WHITE BRAND TEXT & ICON)
========================================================= */

.topbar{

    position:absolute;

    top:0;
    left:0;

    width:100%;

    padding:24px 40px;

    z-index:20;
}


.brand{

    display:inline-flex;

    align-items:center;

    gap:8px;

    color:#ffffff;

    text-decoration:none;

    font-size:1.35rem;

    font-weight:800;

    letter-spacing:-0.4px;

    transition:0.25s ease;
}


.brand i{

    font-size:1.35rem;

    color:#ffffff;

}


.brand:hover{

    color:#d8fff3;

    transform:translateY(-1px);

}


.brand:hover i{

    color:#d8fff3;

}


/* =========================================================
   MAIN AUTH CONTAINER
========================================================= */

.auth-container{

    min-height:100vh;

    display:grid;

    grid-template-columns:1fr 1fr;

}


/* =========================================================
   LEFT BRAND PANEL
========================================================= */

.auth-left{

    position:relative;

    min-height:100vh;

    display:flex;

    flex-direction:column;

    justify-content:center;

    align-items:center;

    text-align:center;

    padding:80px 60px;

    color:#ffffff;

    overflow:hidden;

    background:

    radial-gradient(
        circle at 20% 20%,
        rgba(255,255,255,0.12),
        transparent 30%
    ),

    radial-gradient(
        circle at 80% 80%,
        rgba(56,201,167,0.18),
        transparent 35%
    ),

    linear-gradient(
        145deg,
        #145c4b,
        #0d4f3e 55%,
        #093c30
    );
}


/* decorative circles */

.auth-left::before{

    content:'';

    position:absolute;

    width:420px;

    height:420px;

    border-radius:50%;

    border:1px solid rgba(255,255,255,0.08);

    top:-160px;

    left:-160px;

}


.auth-left::after{

    content:'';

    position:absolute;

    width:500px;

    height:500px;

    border-radius:50%;

    border:1px solid rgba(255,255,255,0.06);

    bottom:-250px;

    right:-200px;

}


/* CONTENT */

.left-content{

    position:relative;

    z-index:2;

    max-width:480px;

}


/* LOGO IMAGE (LEFT PANEL) */

.left-logo-img{

    width:80px;

    height:80px;

    object-fit:cover;

    border-radius:22px;

    margin-bottom:24px;

    box-shadow:
    0 12px 30px rgba(0,0,0,0.25);

    border:2px solid rgba(255,255,255,0.2);
}


/* HEADING */

.auth-left h1{

    font-size:3.2rem;

    font-weight:800;

    letter-spacing:-1.5px;

    line-height:1.12;

    margin-bottom:18px;
}


/* DESCRIPTION */

.auth-left p{

    color:rgba(255,255,255,0.78);

    font-size:1rem;

    line-height:1.8;

    max-width:400px;

    margin:0 auto;
}


/* BENEFITS */

.left-features{

    display:flex;

    justify-content:center;

    flex-wrap:wrap;

    gap:10px;

    margin-top:32px;
}


.left-feature{

    display:flex;

    align-items:center;

    gap:7px;

    padding:9px 14px;

    border-radius:50px;

    background:rgba(255,255,255,0.08);

    border:1px solid rgba(255,255,255,0.10);

    color:rgba(255,255,255,0.86);

    font-size:12px;

    font-weight:600;
}


.left-feature i{

    color:#69e0be;

}


/* =========================================================
   RIGHT SIDE
========================================================= */

.auth-right{

    min-height:100vh;

    display:flex;

    justify-content:center;

    align-items:center;

    padding:80px 40px;

    background:

    radial-gradient(
        circle at bottom right,
        rgba(56,201,167,0.08),
        transparent 40%
    ),

    #f7fcfa;
}


/* =========================================================
   SIGN IN CARD
========================================================= */

.signin-card{

    width:100%;

    max-width:440px;

    background:rgba(255,255,255,0.96);

    border:1px solid rgba(31,122,99,0.08);

    border-radius:28px;

    padding:42px 38px;

    box-shadow:

    0 25px 70px rgba(13,79,62,0.10),

    0 5px 20px rgba(13,79,62,0.05);

    text-align:center;

    animation:cardAppear 0.5s ease;
}


@keyframes cardAppear{

    from{

        opacity:0;

        transform:translateY(15px);

    }

    to{

        opacity:1;

        transform:translateY(0);

    }

}


/* =========================================================
   TITLE
========================================================= */

.signin-card h2{

    color:var(--dark);

    font-size:2rem;

    font-weight:800;

    letter-spacing:-0.7px;

    margin-bottom:6px;
}


.signin-subtitle{

    color:var(--muted);

    font-size:0.9rem;

    margin-bottom:28px;
}


/* =========================================================
   ALERTS
========================================================= */

.alert{

    border:none;

    border-radius:14px;

    padding:13px 15px;

    font-size:0.86rem;

    margin-bottom:18px;
}


.alert-success{

    background:#eafaf3;

    color:#146c4f;

    border:1px solid #ccefe1;
}


.alert-danger{

    background:#fff1f1;

    color:#a12a2a;

    border:1px solid #f7d4d4;
}


/* =========================================================
   FORM
========================================================= */

.form-label{

    display:block;

    text-align:left;

    font-size:13px;

    font-weight:600;

    color:#334e45;

    margin-bottom:7px;
}


.form-control{

    width:100%;

    height:54px;

    border-radius:14px;

    border:1px solid var(--border);

    background:#fbfdfc;

    padding:12px 16px;

    color:var(--dark);

    font-size:0.92rem;

    transition:0.25s ease;

    box-shadow:none;
}


.form-control::placeholder{

    color:#9aa8a2;
}


.form-control:hover{

    border-color:#c7ddd5;

}


.form-control:focus{

    border-color:var(--primary);

    background:#ffffff;

    box-shadow:
    0 0 0 4px rgba(31,122,99,0.10);

}


/* =========================================================
   PASSWORD
========================================================= */

.password-wrapper{

    position:relative;
}


.toggle-password{

    position:absolute;

    top:50%;

    right:17px;

    transform:translateY(-50%);

    color:#7d8c86;

    font-size:1rem;

    cursor:pointer;

    transition:0.2s;
}


.toggle-password:hover{

    color:var(--primary);

}


/* =========================================================
   MAIN BUTTON
========================================================= */

.btn-main{

    width:100%;

    height:54px;

    border:none;

    border-radius:14px;

    background:

    linear-gradient(
        135deg,
        #1f7a63,
        #145c4b
    );

    color:#ffffff;

    font-size:0.94rem;

    font-weight:700;

    letter-spacing:0.1px;

    transition:0.25s ease;

    box-shadow:
    0 10px 24px rgba(31,122,99,0.18);
}


.btn-main:hover{

    color:#ffffff;

    transform:translateY(-2px);

    box-shadow:
    0 14px 30px rgba(31,122,99,0.25);
}


.btn-main:active{

    transform:translateY(0);

}


/* =========================================================
   DIVIDER
========================================================= */

.divider{

    display:flex;

    align-items:center;

    gap:12px;

    margin:22px 0;

    color:#9aa8a2;

    font-size:12px;
}


.divider::before,
.divider::after{

    content:'';

    flex:1;

    height:1px;

    background:#e5eeea;
}


/* =========================================================
   GOOGLE BUTTON
========================================================= */

.btn-google{

    height:52px;

    width:100%;

    display:flex;

    align-items:center;

    justify-content:center;

    gap:9px;

    border-radius:14px;

    border:1px solid var(--border);

    background:#ffffff;

    color:#334e45;

    text-decoration:none;

    font-size:0.9rem;

    font-weight:600;

    transition:0.25s ease;
}


.btn-google i{

    font-size:1rem;

}


.btn-google:hover{

    background:#f7fbf9;

    border-color:#c9ddd5;

    color:var(--primary-dark);

    transform:translateY(-1px);

}


/* =========================================================
   AUTH LINKS
========================================================= */

.auth-links{

    margin-top:24px;

    color:#7b8984;

    font-size:0.88rem;
}


.auth-links a{

    color:var(--primary);

    font-weight:700;

    text-decoration:none;

    margin-left:3px;
}


.auth-links a:hover{

    color:var(--primary-dark);

    text-decoration:underline;

}


/* =========================================================
   MOBILE
========================================================= */

@media(max-width:991px){

    .auth-container{

        grid-template-columns:1fr;

    }


    .auth-left{

        min-height:360px;

        padding:100px 30px 60px;

    }


    .auth-left h1{

        font-size:2.5rem;

    }


    .auth-right{

        min-height:auto;

        padding:50px 24px 70px;

    }


    .signin-card{

        max-width:460px;

    }

}


/* =========================================================
   MOBILE 768
========================================================= */

@media(max-width:768px){

    .topbar{

        padding:20px;

    }


    .brand{

        font-size:1.15rem;

    }


    .auth-left{

        min-height:330px;

        padding:95px 22px 50px;

    }


    .left-logo-img{

        width:64px;

        height:64px;

        border-radius:19px;

        margin-bottom:20px;

    }


    .auth-left h1{

        font-size:2.1rem;

        letter-spacing:-0.8px;

    }


    .auth-left p{

        font-size:0.9rem;

        line-height:1.6;

    }


    .left-features{

        margin-top:24px;

        gap:7px;

    }


    .left-feature{

        font-size:11px;

        padding:8px 11px;

    }


    .auth-right{

        padding:35px 16px 55px;

    }


    .signin-card{

        border-radius:24px;

        padding:32px 22px;

    }


    .signin-card h2{

        font-size:1.7rem;

    }

}


/* =========================================================
   SMALL MOBILE
========================================================= */

@media(max-width:480px){

    .topbar{

        padding:18px;

    }


    .auth-left{

        min-height:300px;

        padding:85px 18px 40px;

    }


    .auth-left h1{

        font-size:1.8rem;

    }


    .auth-left p{

        font-size:0.85rem;

    }


    .left-features{

        display:none;

    }


    .auth-right{

        padding:24px 12px 45px;

    }


    .signin-card{

        padding:28px 18px;

        border-radius:22px;

    }


    .signin-card h2{

        font-size:1.55rem;

    }


    .form-control{

        height:50px;

        font-size:0.88rem;

    }


    .btn-main{

        height:50px;

    }


    .btn-google{

        height:50px;

    }

}

</style>

</head>


<body>


<!-- =====================================================
     TOP BRAND
===================================================== -->

<div class="topbar">

    <a href="<c:url value='/' />" class="brand">

        <i class="bi bi-leaf-fill"></i>

        ZingVita

    </a>

</div>


<!-- =====================================================
     AUTH CONTAINER
===================================================== -->

<div class="auth-container">


    <!-- =================================================
         LEFT SIDE
    ================================================== -->

    <section class="auth-left">

        <div class="left-content">

            <!-- LOGO IMAGE ABOVE WELCOME BACK -->

            <img
                src="<c:url value='/assets/zingvitaLogo.jpg'/>"
                alt="ZingVita Logo"
                class="left-logo-img"
            >


            <h1>
                Welcome Back 👋
            </h1>


            <p>
                Sign in to continue your journey towards
                a healthier, more energetic lifestyle with ZingVita.
            </p>


            <div class="left-features">

                <div class="left-feature">
                    <i class="bi bi-leaf-fill"></i>
                    Natural Wellness
                </div>

                <div class="left-feature">
                    <i class="bi bi-shield-check"></i>
                    Trusted Quality
                </div>

                <div class="left-feature">
                    <i class="bi bi-heart-fill"></i>
                    Made with Care
                </div>

            </div>

        </div>

    </section>


    <!-- =================================================
         RIGHT SIDE
    ================================================== -->

    <section class="auth-right">


        <div class="signin-card">


            <!-- TITLE -->

            <h2>
                Sign In
            </h2>

            <p class="signin-subtitle">
                Access your ZingVita account
            </p>


            <!-- =================================================
                 SUCCESS MESSAGE
            ================================================== -->

            <c:if test="${param.success == 'created'}">

                <div class="alert alert-success">

                    <i class="bi bi-check-circle-fill me-2"></i>

                    Account created successfully

                </div>

            </c:if>


            <!-- =================================================
                 ERROR MESSAGE
            ================================================== -->

            <c:if test="${not empty param.error}">

                <div class="alert alert-danger">

                    <i class="bi bi-exclamation-circle-fill me-2"></i>

                    <c:choose>

                        <c:when test="${param.error == 'invalid'}">
                            Incorrect email or password
                        </c:when>

                        <c:when test="${param.error == 'email'}">
                            Enter valid Gmail
                        </c:when>

                        <c:when test="${param.error == 'password'}">
                            Password must be 8+ chars
                        </c:when>

                        <c:when test="${param.error == 'admin'}">
                            Use admin login
                        </c:when>

                        <c:when test="${param.error == 'csrf'}">
                            Invalid request detected
                        </c:when>

                    </c:choose>

                </div>

            </c:if>


            <!-- =================================================
                 SIGN IN FORM
            ================================================== -->

            <form
                action="<c:url value='/checkUser' />"
                method="post"
            >


                <!-- CSRF -->

                <input
                    type="hidden"
                    name="csrfToken"
                    value="${csrfToken}"
                />


                <!-- EMAIL -->

                <div class="mb-3">

                    <label class="form-label">
                        Email Address
                    </label>

                    <input
                        type="email"
                        name="username"
                        value="<c:out value='${param.username}'/>"
                        class="form-control"
                        placeholder="Enter your Gmail"
                        autocomplete="email"
                        required
                    >

                </div>


                <!-- PASSWORD -->

                <div class="mb-4 password-wrapper">

                    <label class="form-label">
                        Password
                    </label>

                    <input
                        type="password"
                        id="password"
                        name="password"
                        class="form-control"
                        placeholder="Enter your password"
                        autocomplete="current-password"
                        required
                    >

                    <i
                        class="bi bi-eye toggle-password"
                        onclick="togglePassword('password', this)"
                    ></i>

                </div>


                <!-- SUBMIT -->

                <button
                    type="submit"
                    class="btn btn-main"
                >

                    <i class="bi bi-box-arrow-in-right me-2"></i>

                    Sign In

                </button>


            </form>


            <!-- DIVIDER -->

            <div class="divider">

                <span>OR</span>

            </div>


            <!-- GOOGLE LOGIN -->

            <a
                href="<c:url value='/googleLogin' />"
                class="btn-google"
            >

                <i class="bi bi-google"></i>

                Continue with Google

            </a>


            <!-- SIGN UP -->

            <div class="auth-links">

                Don't have an account?

                <a href="<c:url value='/SignUp' />">

                    Create Account

                </a>

            </div>


        </div>


    </section>


</div>


<!-- =====================================================
     PASSWORD TOGGLE
===================================================== -->

<script>

function togglePassword(id, icon) {

    const input = document.getElementById(id);

    if (input.type === "password") {

        input.type = "text";

        icon.classList.replace(
            "bi-eye",
            "bi-eye-slash"
        );

    } else {

        input.type = "password";

        icon.classList.replace(
            "bi-eye-slash",
            "bi-eye"
        );

    }

}

</script>


</body>

</html>