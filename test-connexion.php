<?php 
$host ="127.0.0.1";
$port= 3306;
$dbname ='moodbase';
$username='root';
$password='12345';
try{
 $pdo = new PDO(
  "mysql:host=$host;port=$port;dbname=$dbname;charset=utf8mb4",
   $username,
   $password
  
 );
 echo 'db contected';
}catch(PDOException $ex){
 echo $ex->getMessage();
}

?>