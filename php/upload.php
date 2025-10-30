<?php

class Upload extends Db_object{
    protected static $db_table = "images";
    protected static $db_table_columns = array('id','file_path', 'file_path_thumbnail', 'jewelry_id', 'is_primary', 'created_on', 'deleted_on');       
    public $id;
    public $file_path;
    public $file_path_thumbnail;
    public $jewelry_id;
    public $is_primary;
    public $created_on;
    public $deleted_on;

    public $tmp_path;
    public $upload_directory = "uploads";    
    public $thumbnail_directory = "uploads/thumbnails";   

    public $upload_errors_array = array(
        UPLOAD_ERR_OK           =>"There is no error",
        UPLOAD_ERR_INI_SIZE     =>"The uploaded file exceeds the upload_max_filesize directive in php.ini",
        UPLOAD_ERR_FORM_SIZE    =>"The uploaded file exceeds the MAX_FILE_SIZE directive that was specified in the HTML form.",
        UPLOAD_ERR_PARTIAL      =>"The uploaded file was only partially uploaded.",
        UPLOAD_ERR_NO_FILE      =>"No file was uploaded.",
        UPLOAD_ERR_NO_TMP_DIR   =>"Missing a temporary folder. Introduced in PHP 5.0.3.",
        UPLOAD_ERR_CANT_WRITE   =>"Failed to write file to disk. Introduced in PHP 5.1.0.",
        UPLOAD_ERR_EXTENSION    =>" A PHP extension stopped the file upload. PHP does not provide a way to ascertain which extension caused the file upload to stop; 
        examining the list of loaded extensions with phpinfo() may help. Introduced in PHP 5.2.0."
    );
    public $custom_upload_errors_array = array();

    public function picture_path($directory){
        return SITE_ROOT . DS . $directory . DS . $this->name;
    }
    public static function find_by_jewelry_id($jewelry_id){
        global $database;
        $sql = "SELECT * FROM " . self::$db_table . " WHERE jewelry_id= $jewelry_id";
        return static::multi_result_query($sql);
    }
    public static function find_primary_by_jewelry_id($jewelry_id){
        global $database;
        $sql = "SELECT * FROM " .static::$db_table . " WHERE jewelry_id= $jewelry_id AND is_primary = 1 LIMIT 1";
        $result_array = static::multi_result_query($sql);        
        return !empty($result_array) ? array_shift($result_array) : '0';
    }
    //this is taking (super gloabl) $_FILES['file_upload'] as an argument
    
    public function set_file($file){                    
        if($this->check_errors($file)){
            $this->name = basename($file['name']);   
            $this->file_path = $this->upload_directory . "/" . $this->name;                 
            $this->file_path_thumbnail = $this->thumbnail_directory . "/" . $this->name;     
            $this->tmp_path = $file['tmp_name'];
            return true;
        }
        else{
            return false;
        }
    }

    public function check_errors($file){
        if(empty($file) || !$file || !is_array($file)){
            $this->custom_upload_errors_array[] = "No file found";
            return false;
        }
        elseif(empty(basename($file['name'])) || empty($file['tmp_name'])){                
            $this->custom_upload_errors_array[] = "File was not available";
            return false;
        }
        //check standard errors if file was uploaded correctly
        elseif($file['error'] !=0){
            $this->custom_upload_errors_array[] = $this->upload_errors_array[$file['error']];
            return false;
        }else{
            return true;
        }
    }

    public function move_file(){
        //if it already exists, delete before saving
        if($this->id){
            if (file_exists($this->name)) {
                if(!$this->delete_photo($this->upload_directory)){
                    return false;
                }if(!$this->delete_photo($this->thumbnail_directory)){
                    return false;
                }
            }
        }
        if(!empty($this->custom_upload_errors_array)){
            return false;
        }
        $target_path = $this->picture_path($this->upload_directory);
        $thumb_path = $this->picture_path($this->thumbnail_directory);
        if($this->resizeImage($this->tmp_path, $target_path, false)){
            if(!$this->resizeImage($target_path, $thumb_path, true)){
                $this->custom_upload_errors_array[] = "Thumbnail could not be created";
                return false;
            }
            if($this->save()){
                unset($this->tmp_path);
                return true;
            }  
        }
        else{
            $this->custom_upload_errors_array[] = "Please check your permissions for uploading from selected folder";
            return false;
        }
       
    }

    public function delete_photo($directory){
        if($this->delete()){
            $target_path = $this->picture_path($directory);            
            return unlink($target_path) ? true : false;            
        }else{
            return false;
        }

    }
    
    function resizeImage($original_path, $destination_path, $is_thumbnail){
        if($is_thumbnail == true){
            $target_size = 800;
        }else{
            $target_size = 1900;
        }
        $arr_image_details = getimagesize($original_path); // pass id to thumb name
        $original_width = $arr_image_details[0];
        $original_height = $arr_image_details[1];
        if ($original_width > $original_height) {
            $new_width = $target_size;
            $ratio = $original_height/$original_width;
            $new_height = $new_width*$ratio;
        } else {
            $new_height = $target_size;
            $ratio = $original_width/$original_height;
            $new_width = $new_height*$ratio;
        }
        if ($arr_image_details[2] == IMAGETYPE_GIF) {
            $imgt = "ImageGIF";
            $imgcreatefrom = "ImageCreateFromGIF";
        }
        if ($arr_image_details[2] == IMAGETYPE_JPEG) {
            $imgt = "ImageJPEG";
            $imgcreatefrom = "ImageCreateFromJPEG";
        }
        if ($arr_image_details[2] == IMAGETYPE_PNG) {
            $imgt = "ImagePNG";
            $imgcreatefrom = "ImageCreateFromPNG";
        }
        if ($imgt) {
            $old_image = $imgcreatefrom("$original_path");
            $new_image = imagecreatetruecolor($new_width, $new_height);
            imagecopyresized($new_image, $old_image, 0, 0, 0, 0, $new_width, $new_height, $original_width, $original_height);
            $imgt($new_image, $destination_path);
            return true;
        }
    }
}
?>