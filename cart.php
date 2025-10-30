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
            <!-- <div class="hamburger">
                hamburger
            </div> --> 
        </nav>
        <div id="cart-wrapper">
            <div id="left">
                <span class="body">< Continue Shopping</span>
                <div class="title padded-header">Shopping Bag</div> 
                <ul>
                    <li>
                        <?php $primary = Upload::find_primary_by_jewelry_id($listing->id); ?>
                        <img src='<?php echo $primary->upload_directory."/".$primary->file_path;?>'> 
                        <div>
                            <div class="sub-title"><?php echo $listing->name?>  </div> 
                            <div class="spaced body">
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
                                <span class="right"> 

                                
                                    <?php $material = new Materials;
                                    $price = $material->get_price_by_material($listing->wire_length, 1); 
                                    echo $price;?></span>
                                    <input id="single-price" class="hide" value="<?=$price;?>"></input>
                            </div>
                        </div>
                    </li>            
                </ul>
                <div class="sub-title padded-header">Iris Blue Box</div> 
                <div>
                    <div id="right">
                        
                        <div class="sub-title">Every purchase comes in an iconic Iris Blue Box ® crowned with a white satin ribbon </div> <br>
                        <img src="uploads/package.jpg" style="width:40vw" alt="">
                    </div>
                </div>
            </div>
            <div id="right">
                Enjoy complimentary shipping and returns.<br><br>
                <hr>
                Order Summary<br><br>
                Subtotal <br>
                <span id="grand-total"></span>
                Complimentary Standard Delivery $0.00<br>
                <?php 
                $date = date('m-d', strtotime('+5 days'));
                $dayofweek = date('w', strtotime($date));
                //$result = date('Y-m-d', strtotime(($day - $dayofweek).' day', strtotime($date)));
                echo $dayofweek;
                ?>
                Delivery by Thursday, 01/16<br><br>

                <hr>
                Need It Sooner? <br>
                
                <span id="expedited-total"></span>
                Estimate <br>                
                <span id="expedited-cost"></span>
                Estimated Total<br>                
                <span id="expedited-total"></span>
                <br><br>

                <hr>
                Shipping & Returns<br>
                Gemstone Care & Enhancement<br>
                Proposition 65 (CA Residents)<br>
                Privacy Policy
            </div>
        </div>       
    </div>    
    
    <script type="text/javascript" src="js/select.js"></script> 
    <script type="text/javascript" src="js/inputChange.js"></script> 
    <script type="text/javascript" src="js/images.js"></script> 
</body>