<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Site Pro Démo</title>
    <style>
        :root {
            --primary: #4e73df;
            --secondary: #1cc88a;
            --dark: #1e1e2d;
            --light: #f8f9fc;
            --text: #333;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background: var(--light);
            color: var(--text);
            line-height: 1.6;
            opacity: 0;
            transition: opacity 1s ease-in;
        }

        header {
            background: var(--primary);
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        header h1 {
            font-size: 1.5rem;
        }

        nav a {
            color: white;
            margin-left: 15px;
            text-decoration: none;
            font-weight: bold;
            transition: color 0.3s;
        }

        nav a:hover {
            color: var(--secondary);
        }

        main {
            max-width: 1100px;
            margin: auto;
            padding: 20px;
        }

        .hero {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            padding: 50px 20px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 30px;
        }

        .hero h2 {
            font-size: 2rem;
            margin-bottom: 15px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        footer {
            text-align: center;
            padding: 15px;
            background: var(--dark);
            color: white;
            margin-top: 40px;
        }

        /* Bouton flottant mode sombre */
        #themeBtn {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background: var(--primary);
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 50px;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
            transition: background 0.3s;
        }

        #themeBtn:hover {
            background: var(--secondary);
        }

        /* Mode sombre */
        .dark-mode {
            background: #121212;
            color: white;
        }

        .dark-mode .card {
            background: #1e1e1e;
            color: white;
        }

        .dark-mode header {
            background: #000;
        }

        .dark-mode footer {
            background: #000;
        }
    </style>
</head>
<body>
    <header>
        <h1>Mon Site Pro</h1>
        <nav>
            <a href="#">Accueil</a>
            <a href="#">Services</a>
            <a href="#">Contact</a>
        </nav>
    </header>

    <main>
        <section class="hero">
            <h2>Bienvenue sur notre site professionnel</h2>
            <p>Nous créons des solutions modernes, sécurisées et performantes pour nos clients.</p>
        </section>

        <section class="cards">
            <div class="card">
                <h3>Design moderne</h3>
                <p>Une interface esthétique, fluide et responsive pour tous les appareils.</p>
            </div>
            <div class="card">
                <h3>Sécurité renforcée</h3>
                <p>Protection des données et respect des bonnes pratiques de cybersécurité.</p>
            </div>
            <div class="card">
                <h3>Performance</h3>
                <p>Chargement rapide, optimisation des ressources et fluidité garantie.</p>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2025 Mon Site Pro - Tous droits réservés</p>
    </footer>

    <button id="themeBtn">🌙</button>

    <script>
        // Apparition fluide au chargement
        window.addEventListener("load", () => {
            document.body.style.opacity = "1";
        });

        // Bouton mode sombre
        document.getElementById("themeBtn").addEventListener("click", () => {
            document.body.classList.toggle("dark-mode");
        });

        // Simple protection contre injection JS via URL
        const cleanURL = window.location.href.replace(/<|>|javascript:/gi, "");
        if (window.location.href !== cleanURL) {
            window.location.href = cleanURL;
        }
    </script>
</body>
</html>
