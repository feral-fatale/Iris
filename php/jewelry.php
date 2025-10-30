<?php

class Jewelry extends Db_object{
    
    protected static $db_table = "jewelry";
    protected static $db_table_columns = array('id', 'name', 'description', 'wire_length', 'is_listed', 'seo_terms', 
    'created_on', 'updated_on', 'deleted_on' );
    public $id;
    public $name;
    public $description;
    public $wire_length;
    public $is_listed;
    public $seo_terms;
    public $deleted_on;
    public $updated_on;
    public $created_on;
    
    public static function find_all_active(){
        return static::multi_result_query("SELECT * FROM " .static::$db_table. " WHERE is_listed=1");
    }
}
?>