<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <?php
    $bdd = new PDO('mysql:host=localhost;dbname=site;', 'root', '');
    $livre = $bdd->query('SELECT * FROM livres');
    if(isset($_GET['nom']) AND !empty($_Get['nom'])) {
        $site = htmlspecialchars($_GET['nom']);
        $livre = $bdd->query('SELECT * FROM  WHERE livre LIKE "%'.$site.'%"
        );
    }
    <section>
        <?php
        if($livre->rowCount() > 0) {

        }else
        ?>
        <p>Aucune livre trouvée</p>
    </section>
    
    ?>
</body>
</html>