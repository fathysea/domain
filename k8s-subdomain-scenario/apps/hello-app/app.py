from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route('/')
def get_hello():
    return jsonify({
        "service": "hello",
        "message": "Hello World!",
        "pod": os.environ.get('HOSTNAME', 'unknown'),
        "greeting": "Welcome to the hello service"
    })

@app.route('/health')
def health():
    return jsonify({"status": "healthy"})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)