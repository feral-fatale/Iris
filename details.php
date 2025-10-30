<?php ob_start(); ?>
<?php require_once("php/init.php"); ?>
<head>

    <link rel="stylesheet" href="css/main.css" />
    <link rel="stylesheet" href="css/layout.css" />
    <link rel="stylesheet" href="css/animations.css" />
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>

    
    <?php 
    if(isset($_GET["r"]) || !empty($_GET["r"])){
        $id = htmlspecialchars($_GET["r"]);
    }else{
        redirect("index.php");
    }
        $listing = Jewelry::find_by_id($id);
    ?>
</head>
<body>
    <div id="wrapper-with-nav">
        <nav>
            <div class="logo" onclick="window.location.href='index.php'">
                Iris Jewelers
            </div>
            <div class="icon">                
            </div>
            <div class="icon">
                <img src="resources/icons/cart.png" class="cart"  onclick="window.location.href='cart.php'">
            </div>
        </nav>
        <div id="detail-wrapper">
            <div id="thumbnails">
                <?php $images = Upload::find_by_jewelry_id($listing->id); 
                foreach($images as $image) :?>
                    <img onclick="changeImage(this)" src='<?php echo $image->upload_directory."/".$image->file_path;?>'>  
                <?php endforeach; ?>
            </div>
            <div class="slide-rotate-ver-l-bck">
                <?php $primary = Upload::find_primary_by_jewelry_id($listing->id); ?>
                <img id="main-image" src='<?php echo $primary->upload_directory."/".$primary->file_path;?>'>                        
            </div>
            <div class="item-details">
                <div class="title">
                    <?php echo $listing->name?>                  
                </div>
                <div class="customizer li">
                    <div class="label">
                        Quantity
                    </div>
                    <div class="incrementer">
                        <div class="button dec hide">
                            -
                        </div>     
                        <div class="quantity">
                            1
                        </div>
                        <div class="button inc">
                            +
                        </div> 
                    </div>
                </div>
                <div class="customizer li">
                    <div class="label">
                        Material
                    </div>
                    <div class="selecter">
                        <select id="material">
                            <option value="hide">-- select --</option>
                            <?php 
                                $materials = Materials::find_all();
                                foreach($materials as $material){
                                    echo "<option value='".$material->id."'>".$material->name."</option>";
                                }
                            ?>
                            
                            
                        </select>
                    </div>                    
                </div>
                <div class="right">  
                    <span class='cost-display' id='0' data-material-id='0'> - </span>
                    <?php 
                        foreach($materials as $material): ?>
                             <?php $price = $material->get_price_by_material($listing->wire_length, $material->id);                            
                            echo "<span class='cost-display invisible' data-material-id='".$material->id."' id='".$material->id."'>$".$price."</span>";?>                        
                        <?php endforeach; ?>
                </div>

                <div class="button" onclick="window.location.href='cart.php?r=<?php echo $listing->id; ?>'">
                    add to bag
                </div>
                <div class="description">
                    <div class="sub-title">
                    Description & Details
                    </div>
                    <div class="body">
                        <?php echo $listing->description; ?>
                    </div>
                </div>
            </div>
        </div>
        
    </div>    
    <script type="text/javascript" src="js/select.js"></script> 
    <script type="text/javascript" src="js/inputChange.js"></script> 
    <script type="text/javascript" src="js/images.js"></script> 
</body>