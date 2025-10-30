<?php

class Materials extends Db_object{
    
    protected static $db_table = "materials";
    protected static $db_table_columns = array('id', 'name', 'description', 'cost_per_foot', 'cost_per_mm');
    public $id;
    public $name;
    public $description;
    public $cost_per_foot;
    public $cost_per_mm;

    public function get_price($wire_length, $cost){
        $standard_expenses = 20;
        $price = round((($wire_length * 2 * $cost) + $standard_expenses)*2.5); //2 lengths of wire, mult by cost per mm, plus standard expenses = breaking even. *2.5 for profit   
        return $price;
    }
    public function get_price_range($wire_length){
        $materials = Materials::find_all();
        $range = [];
        foreach($materials as $material){
            $range[] .= $this->get_price($wire_length, $material->cost_per_mm);
        }
        $rangeString = "$".min($range) . " - $" . max($range);
        return $rangeString;
    }
    public function get_price_by_material($wire_length, $material_id){
        $material = Materials::find_by_id($material_id);
        $expense = $material->cost_per_mm*4;
        $price = $this->get_price($wire_length, $expense);
        return $price;
    }
    
}
?>