from flask import Flask, render_template
import mysql.connector
import os

app = Flask(__name__)

def get_db_connection():
    """Crée une connexion à la base de données MySQL"""
    connection = mysql.connector.connect(
        host=os.getenv('MYSQL_HOST', 'mysql'),
        user=os.getenv('MYSQL_USER', 'student'),
        password=os.getenv('MYSQL_PASSWORD', 'student'),
        database=os.getenv('MYSQL_DATABASE', 'jeux')
    )
    return connection

@app.route('/')
def index():
    """Page d'accueil affichant tous les jeux vidéo"""
    try:
        connection = get_db_connection()
        cursor = connection.cursor(dictionary=True)
        
        cursor.execute("SELECT * FROM jeux_video")
        jeux = cursor.fetchall()
        
        cursor.close()
        connection.close()
        
        return render_template('index.html', jeux=jeux)
    
    except mysql.connector.Error as err:
        return f"Erreur de connexion à la base de données: {err}"

@app.route('/stats')
def stats():
    """Page affichant des statistiques sur les jeux"""
    try:
        connection = get_db_connection()
        cursor = connection.cursor(dictionary=True)
        
        stats_queries = {
            'nb_jeux': "SELECT COUNT(*) as total FROM jeux_video",
            'prix_moyen': "SELECT AVG(prix) as moyenne FROM jeux_video",
            'prix_max': "SELECT MAX(prix) as maximum FROM jeux_video",
            'prix_min': "SELECT MIN(prix) as minimum FROM jeux_video",
            'nb_possesseurs': "SELECT COUNT(DISTINCT possesseur) as total FROM jeux_video"
        }
        
        stats = {}
        for key, query in stats_queries.items():
            cursor.execute(query)
            result = cursor.fetchone()
            stats[key] = result[list(result.keys())[0]]
        
        cursor.close()
        connection.close()
        
        return render_template('stats.html', stats=stats)
    
    except mysql.connector.Error as err:
        return f"Erreur de connexion à la base de données: {err}"

@app.route('/possesseur/<nom>')
def jeux_par_possesseur(nom):
    """Affiche les jeux d'un possesseur spécifique"""
    try:
        connection = get_db_connection()
        cursor = connection.cursor(dictionary=True)
        
        cursor.execute("SELECT * FROM jeux_video WHERE possesseur = %s", (nom,))
        jeux = cursor.fetchall()
        
        cursor.close()
        connection.close()
        
        return render_template('possesseur.html', nom=nom, jeux=jeux)
    
    except mysql.connector.Error as err:
        return f"Erreur de connexion à la base de données: {err}"

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0')
