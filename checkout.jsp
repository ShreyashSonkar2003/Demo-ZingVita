<!DOCTYPE html>
<html>
<head>

<title>Checkout - ZingVita</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">


<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">


<!-- Bootstrap Icons (Required for Footer Icons) -->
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
        var(--cream)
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



/* CHECKOUT CARD */

.checkout-box{

    max-width:780px;

    margin:auto;

    background:#fff;

    border:1px solid var(--border);

    border-radius:28px;

    padding:45px;

    box-shadow:var(--shadow);

    position:relative;

    overflow:hidden;

}



.checkout-box::before{

    content:"";

    position:absolute;

    width:220px;

    height:220px;

    border-radius:50%;

    background:rgba(23,79,54,.05);

    right:-80px;

    top:-80px;

}



.checkout-box:hover{

    transform:translateY(-3px);

    transition:.3s;

}



.checkout-box h2{

    color:var(--primary-dark);

    font-weight:800;

    font-size:32px;

}



/* INPUT */

.form-control{

    border-radius:14px;

    padding:14px 15px;

    border:1px solid var(--border);

    transition:.3s;

}



.form-control:focus{

    border-color:var(--primary);

    box-shadow:

    0 0 0 4px rgba(23,79,54,.10);

}



.form-control::placeholder{

    color:#9ca3af;

}



/* BUTTON */

.btn-pay{

    display:inline-flex;

    align-items:center;

    justify-content:center;

    gap:10px;


    background:var(--primary);

    color:#fff;

    border:none;

    border-radius:14px;

    padding:14px 35px;

    min-width:260px;

    font-weight:700;

    font-size:15px;


    box-shadow:

    0 12px 25px rgba(23,79,54,.25);


    transition:.3s;

}



.btn-pay:hover{

    background:var(--primary-dark);

    color:#fff;

    transform:translateY(-3px);

}



/* MODAL */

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

    color:white;

    border:none;

    border-radius:12px;

    padding:10px 22px;

}


.btn-main:hover{

    background:var(--primary-dark);

    color:white;

}



/* MOBILE */

@media(max-width:768px){

    main{

        padding-top:90px;

    }


    .checkout-box{

        padding:30px 20px;

        border-radius:22px;

    }


    .checkout-box h2{

        font-size:25px;

    }


    .btn-pay{

        width:100%;

    }

}


</style>

</head>
<body>

<jsp:include page="/WEB-INF/views/header.jsp" />

<main>
<div class="container">

<div class="checkout-box">

<h2 class="text-center mb-4">Secure Checkout</h2>

<form id="checkoutForm" method="post" action="<c:url value='/place-order' />">

<!-- CSRF -->
<input type="hidden" name="csrfToken" value="${csrfToken}">

<!-- NAME + PHONE -->
<div class="row g-3 mb-3">

<div class="col-md-6">
<input type="text" id="name" name="name" class="form-control" placeholder="Full Name">
<small class="text-danger" id="nameError"></small>
</div>

<div class="col-md-6">
<input type="tel" id="contact" name="contact" class="form-control"
       placeholder="Mobile Number"
       maxlength="10"
       oninput="this.value=this.value.replace(/[^0-9]/g,'').slice(0,10)">
<small class="text-danger" id="contactError"></small>
</div>

</div>

<!-- ALT + EMAIL -->
<div class="row g-3 mb-3">

<div class="col-md-6">
<input type="tel" id="altContact" name="altContact" class="form-control"
       placeholder="Alternate Number"
       maxlength="10"
       oninput="this.value=this.value.replace(/[^0-9]/g,'').slice(0,10)">
</div>

<div class="col-md-6">
<input type="email" id="email" name="email" class="form-control" placeholder="Email">
</div>

</div>

<!-- ADDRESS -->
<textarea id="address" name="address" class="form-control mb-3" rows="3" placeholder="Full Address"></textarea>

<input type="text" name="landmark" class="form-control mb-3" placeholder="Landmark">

<div class="row g-3">
    <div class="col-md-6">
        <input type="text" id="city" name="city" class="form-control mb-3" placeholder="City">
    </div>

    <div class="col-md-6">
        <input type="text" id="pincode" name="pincode" class="form-control mb-3"
               placeholder="Pincode"
               maxlength="6"
               oninput="this.value=this.value.replace(/[^0-9]/g,'').slice(0,6)">
    </div>
</div>

<!-- PAYMENT FIELDS -->
<input type="hidden" name="razorpay_payment_id" id="razorpay_payment_id">
<input type="hidden" name="razorpay_order_id" id="razorpay_order_id">
<input type="hidden" name="razorpay_signature" id="razorpay_signature">

<!-- BUTTON -->
<div class="text-center mt-3">
<button type="button" id="payBtn" class="btn btn-pay btn-lg">
Pay & Place Order
</button>
</div>

</form>

</div>

</div>
</main>

<jsp:include page="/WEB-INF/views/footer.jsp" />

<script src="https://checkout.razorpay.com/v1/checkout.js"></script>

<script>

const razorpayUrl = "<c:url value='/razorpay-order' />";
const csrfToken = "${csrfToken}";
const payBtn = document.getElementById('payBtn');

payBtn.onclick = function(){

    payBtn.innerText="Processing...";
    payBtn.disabled=true;

    fetch(razorpayUrl,{
        method:'POST',
        headers:{
            "Content-Type":"application/x-www-form-urlencoded"
        },
        body:"csrfToken=" + csrfToken
    })
    .then(res=>res.json())
    .then(data=>{

        if(data.error){
            alert(data.error);
            resetBtn();
            return;
        }

        var options={
            key:"${rzpKeyId}",
            amount:data.amount,
            currency:data.currency,
            order_id:data.orderId,

            name:"ZingVita",
            description:"Order Payment",

            handler:function(response){

                document.getElementById("razorpay_payment_id").value =
                    response.razorpay_payment_id;

                document.getElementById("razorpay_order_id").value =
                    response.razorpay_order_id;

                document.getElementById("razorpay_signature").value =
                    response.razorpay_signature;

                document.getElementById("checkoutForm").submit();
            },

            modal:{
                ondismiss:function(){
                    alert("Payment cancelled");
                    resetBtn();
                }
            }
        };

        new Razorpay(options).open();
    })
    .catch(()=>{
        alert("Server error");
        resetBtn();
    });
};

function resetBtn(){
    payBtn.disabled=false;
    payBtn.innerText="Pay & Place Order";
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