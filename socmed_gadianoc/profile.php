<?php include 'views/header.php'; ?>

<div class="container">
    <!-- Banner -->
    <div class="banner">
        <div class="pro-pic">
        </div>
        <div class="banner-name">
        <?= $_SESSION['firstname']." ".$_SESSION['lastname'];?>
        </div>
    </div>
    <!-- POST -->
    <div class="post-container">
        <form id="post-form" action="models/add_post.php" method="POST">
              <textarea id ="post-area"name="post-area" placeholder="What's on your mind"></textarea>
            <input type="submit" id="post-buton" value="post">
        </form>
    </div>
</div>
<div class="user-posts">
    <?php
        include 'models/load_user_post.php';
    ?>
  </div>
</div>

<?php include 'views/footer.php'; 
    

