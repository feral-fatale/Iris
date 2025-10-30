$('.inc').click(function () {
    var el = parseInt($('.quantity').text());
    el = el + 1;
    $('.quantity').text(el);
    if (el > 1) {
        $('.dec').removeClass("hide");
    }
});

$('.dec').click(function () {
    var el = parseInt($('.quantity').text());
    el = el - 1;
    $('.quantity').text(el);
    if (el <= 1) {
        $('.dec').addClass("hide");
    } else {
        $('.dec').removeClass("hide");
    }
});


$('.select-options > li').click(function() {
    var optionSelected = $(this).attr('rel');

    //loop through cost display spans and take action on each to show/hide
    $("span.cost-display").each(function () {
        var targetSpan = ($(this).data("material-id"));
        if(optionSelected == targetSpan){
            $(this).removeClass('invisible');
        }else {          
             $(this).addClass('invisible');
        }
    })
});

function updateTotal(quantity) {//get value of price and multiply by value of quantity
  var singlePrice = document.getElementById("single-price");
}