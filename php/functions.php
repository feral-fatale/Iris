<?php

//scans application for undeclared objects
function classAutoLoader($class){
    $class = strtolower($class);
    $path = "php/{$class}.php";
    if(is_file($path) && !class_exists($class)){
        include $path;
    }else{
        die("The file named '{$class}.php' was not found in path '{$path}', or the class '{$class}' does not exist");
    }
}

spl_autoload_register('classAutoLoader');

function redirect($location){
    header("Location: {$location}");
}

?>