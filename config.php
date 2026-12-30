<?php
ob_start();
ini_set('date.timezone','Asia/Manila');
date_default_timezone_set('Asia/Manila');
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

require_once('initialize.php');
require_once('classes/DBConnection.php');
require_once('classes/SystemSettings.php');
$db = new DBConnection;
$conn = $db->conn;

/**
 * Resolve an md5-hashed integer ID from an allowlisted table without requiring md5() in SQL.
 */
function find_id_by_md5($conn, $table, $hash) {
    $allowedTables = array('categories', 'sub_categories', 'products', 'orders');
    if (!in_array($table, $allowedTables, true) || empty($hash)) {
        return 0;
    }
    $hash = strtolower(trim((string)$hash));
    $qry = $conn->query("SELECT id FROM `{$table}`");
    if ($qry && $qry->num_rows > 0) {
        while ($row = $qry->fetch_assoc()) {
            if (md5((string)$row['id']) === $hash) {
                return (int)$row['id'];
            }
        }
    }
    return 0;
}

function redirect($url=''){
	if(!empty($url))
	echo '<script>location.href="'.base_url .$url.'"</script>';
}
function validate_image($file){
	if(!empty($file)){
		if(is_file(base_app.$file)){
			return base_url.$file;
		}else{
			return base_url.'dist/img/no-image-available.png';
		}
	}else{
		return base_url.'dist/img/no-image-available.png';
	}
}
function isMobileDevice(){
    $aMobileUA = array(
        '/iphone/i' => 'iPhone', 
        '/ipod/i' => 'iPod', 
        '/ipad/i' => 'iPad', 
        '/android/i' => 'Android', 
        '/blackberry/i' => 'BlackBerry', 
        '/webos/i' => 'Mobile'
    );

    foreach($aMobileUA as $sMobileKey => $sMobileOS){
        if(isset($_SERVER['HTTP_USER_AGENT']) && preg_match($sMobileKey, $_SERVER['HTTP_USER_AGENT'])){
            return true;
        }
    }
    return false;
}
ob_end_flush();
?>
