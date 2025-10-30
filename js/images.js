function changeImage(origin) {

    target = document.getElementById('main-image');
    target.classList.remove('to-opaque');

    addClass(target, 'to-transparent');

    setTimeout(function () { changeSource(origin, target); }, 500);
    setTimeout(function () { addClass(target, 'to-opaque'); }, 500);
}
function addClass(image, classname) {
    image.classList.add(classname);
}
function changeSource(origin, target) {
    target.src = origin.src;
    target.classList.remove('to-transparent');
}
