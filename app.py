from flask import Flask, jsonify

app = Flask(__name__)

@app.get("/")
def root():
    return jsonify(message="Hola desde Flask en Docker", status="ok")

@app.get("/health")
def health():
    return "OK", 200

if __name__ == "__main__":
    # Para desarrollo local (no se usa en contenedor con gunicorn)
    app.run(host="0.0.0.0", port=8000)
