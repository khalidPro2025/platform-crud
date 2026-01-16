from flask import Flask, jsonify, request
import psycopg2
import smtplib

app = Flask(__name__)

# --- Connexion PostgreSQL ---
conn = psycopg2.connect(
    host="db",
    database="platform",
    user="postgres",
    password="postgres"
)
cursor = conn.cursor()

# --- Envoi mail ---
def send_email(to, subject, body):
    from email.mime.text import MIMEText
    from email.mime.multipart import MIMEMultipart

    msg = MIMEMultipart()
    msg['From'] = "deploy@platform.local"
    msg['To'] = to
    msg['Subject'] = subject
    msg.attach(MIMEText(body, 'plain'))

    import smtplib
    server = smtplib.SMTP("mail", 25)
    server.sendmail(msg['From'], to, msg.as_string())
    server.quit()

# --- Routes CRUD ---
@app.route("/users", methods=["GET", "POST"])
def users():
    if request.method == "POST":
        data = request.json
        cursor.execute("INSERT INTO users(name,email) VALUES(%s,%s)", (data['name'], data['email']))
        conn.commit()
        send_email(data['email'], "Bienvenue", f"Bonjour {data['name']}, votre compte a été créé.")
        return jsonify({"status": "user created"}), 201
    else:
        cursor.execute("SELECT id, name, email FROM users")
        users = cursor.fetchall()
        return jsonify(users)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
