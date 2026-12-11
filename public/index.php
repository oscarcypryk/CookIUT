<?php

session_start();

require_once __DIR__ . '/../vendor/autoload.php';

use App\Controllers\AuthController;
use App\Controllers\NoteController;
use App\Controllers\RecetteController;
use Monolog\Handler\FirePHPHandler;
use Monolog\Handler\StreamHandler;
use Monolog\Logger;

// Initialisation du logger Monolog (TP 9)
$logDir = __DIR__ . DIRECTORY_SEPARATOR . '..' . DIRECTORY_SEPARATOR . 'log';
if (!is_dir($logDir)) {
    mkdir($logDir, 0755, true);
}
$logger = new Logger('app_log');
$logger->pushHandler(new StreamHandler($logDir . DIRECTORY_SEPARATOR . 'app.log', Logger::DEBUG));
$logger->pushHandler(new FirePHPHandler());

$controller = isset($_GET['c']) ? $_GET['c'] : 'recette';
$action = isset($_GET['a']) ? $_GET['a'] : 'index';

switch ($controller) {
    case 'recette':
        $recetteController = new RecetteController();
        switch ($action) {
            case 'index':
                $recetteController->index();
                break;
            case 'show':
                $recetteController->show();
                break;
            case 'createForm':
                $recetteController->createForm();
                break;
            case 'storeAjax':
                $logger->info("Création d'une recette par " . ($_SESSION['user']['email'] ?? ''));
                $recetteController->storeAjax();
                break;
            case 'delete':
                $logger->info("Suppression recette ID " . ($_POST['id'] ?? '') . " par " . ($_SESSION['user']['email'] ?? ''));
                $recetteController->delete();
                break;
            default:
                $_SESSION['message'] = ['danger' => 'Page non trouvée'];
                header('Location: index.php?c=recette&a=index');
                break;
        }
        break;

    case 'note':
        $noteController = new NoteController();
        if ($action === 'rateAjax') {
            $noteController->rateAjax();
        } else {
            $_SESSION['message'] = ['danger' => 'Page non trouvée'];
            header('Location: index.php?c=recette&a=index');
        }
        break;

    case 'auth':
        $authController = new AuthController();
        switch ($action) {
            case 'loginForm':
                $authController->loginForm();
                break;
            case 'login':
                $logger->info("Tentative de connexion de " . ($_POST['email'] ?? ''));
                $authController->login();
                break;
            case 'registerForm':
                $authController->registerForm();
                break;
            case 'register':
                $logger->info("Inscription de " . ($_POST['email'] ?? ''));
                $authController->register();
                break;
            case 'logout':
                $logger->info("Déconnexion de " . ($_SESSION['user']['email'] ?? ''));
                $authController->logout();
                break;
            default:
                $_SESSION['message'] = ['danger' => 'Page non trouvée'];
                header('Location: index.php?c=recette&a=index');
                break;
        }
        break;

    default:
        $_SESSION['message'] = ['danger' => 'Page non trouvée'];
        header('Location: index.php?c=recette&a=index');
        break;
}
