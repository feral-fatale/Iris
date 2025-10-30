<?php

defined('DS') ? null : define('DS', DIRECTORY_SEPARATOR);

//live
//defined('SITE_ROOT') ? null : define('SITE_ROOT', '/home3/qxrdlvmy/public_html/iris');

//local
defined("SITE_ROOT") ? null : define("SITE_ROOT", "C:". DS ."Users". DS ."Rah". DS ."Documents". DS ."Sarah's Files" . DS . "Bluehost FTP" . DS . "Iris");

// Database Connection Constants

// live
// define('DB_HOST','localhost');
// define('DB_USER','qxrdlvmy_sarah');
// define('DB_PASS','qa1zed3c');
// define('DB_NAME','qxrdlvmy_iris');

//local
define('DB_HOST','localhost');
define('DB_USER','root');
define('DB_PASS','');
define('DB_NAME','iris');

?>