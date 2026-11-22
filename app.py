
from flask import Flask, jsonify, request

app = Flask(__name__)

APP_VERSION = "1.0.1"


@app.route("/")
def home():
    return jsonify({
        "message": "DevOps Assessment Microservice",
        "version": APP_VERSION,
        "status": "running"
    })


@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "version": APP_VERSION
    }), 200


@app.route("/calculate", methods=["GET"])
def calculate():
    try:
        a = float(request.args["a"])
        b = float(request.args["b"])
    except (KeyError, ValueError):
        return jsonify({
            "error": "Provide valid numeric values for a and b"
        }), 400

    return jsonify({
        "operation": "addition",
        "result": a + b
    }), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

