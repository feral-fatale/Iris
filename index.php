<?php ob_start(); ?>
<?php require_once("php/init.php"); ?>
<head>

    <link rel="stylesheet" href="css/main.css" />
    <link rel="stylesheet" href="css/layout.css" />
    <link rel="stylesheet" href="css/animations.css" />
</head>
<body>
    <div id="wrapper-no-nav">
        <!-- <nav>
            <div class="logo">
                Iris Jewelers
            </div>
            <div class="icon">
                
            </div>
            <div class="icon">
                <img src="resources/icons/cart.png" class="cart">
            </div>
            <!-- <div class="hamburger">
                hamburger
            </div>  
        </nav> -->
        <header>        
            <div id="left">
                <div class="right-offset">
                    <div class="main-title">
                        Iris 
                    </div>
                    <div class="sub-title">
                        simple . elegant . chic
                    </div>
                </div>               
            </div>
            <div id="right" class="slide-right-half main-image">
                <div id="main-image">
                    <div id="main-description" class="expand-down">
                        like jewelry, a good romance starts with desire
                        <div class="body">a bad romance starts with "ra ra ah ah ah. ro ma, ro ma ma, ga ga, ooh la la"</div>
                    </div>
                </div>            
            </div>
        </header>
        <div id="listing-wrapper">                       
            <?php 
            $listings = Jewelry::find_all_active();
            foreach($listings as $listing) : ?>
                <div class="listing-card grow-focus" onclick="window.location.href='details.php?r=<?php echo $listing->id; ?>'">
                    <?php $image = Upload::find_primary_by_jewelry_id($listing->id); 
                    if($image) : ?>
                        <img src='<?php echo $image->upload_directory."/".$image->file_path;?>'>
                    <?php else : ?>
                        <img src='uploads/default.jpg'>
                    <?php endif;?>      
                    <footer>
                        <span class="title"><?php echo $listing->name; ?></span>
                        <br>
                        <span class="sub-title">
                            <?php $material = new Materials;
                            $price = $material->get_price_range($listing->wire_length); 
                            echo $price;?>
                        </span>
                        
                    </footer>      
                </div> 
            <?php endforeach; ?>
        </div>
    </div>    
</body>