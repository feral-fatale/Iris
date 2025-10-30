<?php

class Db_object {

    //late static binding. Allows us to reference child class using "static::" in place of self::
    public static function find_all(){
        return static::multi_result_query("SELECT * FROM " .static::$db_table );
    }
    public static function find_all_not_deleted(){
        return static::multi_result_query("SELECT * FROM " .static::$db_table. " WHERE deleted_on IS NULL OR deleted_by IS NULL");
    }
    public static function find_by_id($id){
        global $database;
        $sql = "SELECT * FROM " .static::$db_table . " WHERE id= $id LIMIT 1";
        $result_array = static::multi_result_query($sql);        
        return !empty($result_array) ? array_shift($result_array) : '0';
    }
    
    //instructor labels this "find_this_query"
    public static function multi_result_query($sql){
        global $database;
        $result_set = $database->query($sql);
        $the_object_array = array();
        while($row = mysqli_fetch_array($result_set)){
            if(static::instantiation($row) != '0'){
                $the_object_array[] = static::instantiation($row);
            }
            else    
                $the_object_array[] = '';
        }
        return $the_object_array;
    }

    public static function instantiation($rows){        
        //late static binding. Allows us to reference child class
        $calling_class = get_called_class();
        $the_object = new $calling_class;

        foreach($rows as $the_attribute => $value){
            if($the_object->has_the_attribute($the_attribute)){
                $the_object->$the_attribute = $value;
                ///echo "<br>attribute: " . $the_object->$the_attribute;
            }
        }

        return $the_object;
    }

    private function has_the_attribute($the_attribute){
        $this_object_properties = get_object_vars($this);
        return array_key_exists($the_attribute, $this_object_properties);
    }

    protected function table_columns(){
        $properties = array();
        foreach(static::$db_table_columns as $db_column){
            if(property_exists($this, $db_column)){
                $properties[$db_column] = $this->$db_column;
            }
        }
        return $properties;
    }
    
    protected function escaped_properties(){
        global $database;
        $escaped_properties = array();
        foreach($this->table_columns() as $key => $value){            
            $escaped_properties[$key]= $database->escape_string($value);  
        }        
        return $escaped_properties;
    }

    protected function prepare_values_for_sql($escaped_properties){        
        foreach($escaped_properties as $key => $value){      
            if(empty($value) || is_null($value))
                $prepared_properties[$key]= "null";                
            else
                $prepared_properties[$key]= "'".$value."'";  
        }        
        return $prepared_properties;
    }
    protected function add_logging_data($properties, $type_of_log){
        foreach($properties as $key => $value){ 
            $user_id = 1;
            if($_SESSION){
                $user = User::find_by_id($_SESSION['user_id']);   
                $user_id = $user->id;
            }        
            switch ($type_of_log) {
                case "create":
                    if($key == "created_on"){
                        $properties[$key]= date('Y-m-d H:i:s');
                    }                 
                    elseif ($key == "created_by"){
                        $properties[$key]= $user_id; 
                    }
                    break;
                case "update":
                    if($key == "updated_on"){
                        $properties[$key]= date('Y-m-d H:i:s');
                    }                 
                    elseif ($key == "updated_by"){
                        $properties[$key]= $user_id; 
                    }
                    break;
                case "delete":
                    if($key == "deleted_on"){
                        $properties[$key]= date('Y-m-d H:i:s');
                    }                 
                    elseif ($key == "deleted_by"){
                        $properties[$key]= $user_id; 
                    }
                    break;
            }                         
        } 
        return $properties;
    }

    public function save(){
        return isset($this->id) ? $this->update() : $this->create();
    }

    public function create(){
        global $database;
        $escaped_properties = $this->escaped_properties();
        $properties = $this->add_logging_data($escaped_properties, "create");
        $sql_properties = $this->prepare_values_for_sql($properties);

        //check if created_on is null and add it
        echo $sql = "INSERT INTO " .static::$db_table . "(" . implode(",", array_keys($sql_properties)). ")";
        $sql .= "VALUES (";
        $sql .= implode(", ", array_values($sql_properties));
        $sql .= ")";
        if($database->query($sql)){
            $this->id = $database->the_insert_id();
            return true;
        }
        else{
            return false;
        }
    }


    public function update(){
        global $database; 
        
        $escaped_properties = $this->escaped_properties();
        $properties = $this->add_logging_data($escaped_properties, "update");
        $sql_properties = $this->prepare_values_for_sql($properties);
        $property_pairs = array();
        foreach($sql_properties as $key => $value){
            $property_pairs[] = "{$key} = {$value}";
        }

        echo $sql = "UPDATE " .static::$db_table . " SET ".
        implode(", " , $property_pairs).
        " WHERE id = " . $database->escape_string($this->id).
        " LIMIT 1";

        $database->query($sql);
        return (mysqli_affected_rows($database->connection) == 1) ? true : false;

    }

    public function delete(){
        global $database;
        $escaped_properties = $this->escaped_properties();
        $properties = $this->add_logging_data($escaped_properties, "delete");
        $sql = "DELETE FROM " .static::$db_table . " WHERE id = ";
        $sql .= $this->id;
        $sql .= " LIMIT 1";

        $database->query($sql);        
        return (mysqli_affected_rows($database->connection) == 1) ? true : false;
    }

    public function set_attribute($attribute, $value){         
        return ($this->$attribute = $value) ? true : false;
    }
}

?>