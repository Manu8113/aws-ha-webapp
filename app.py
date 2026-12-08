from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return """
    <h1>Welcome to AWS DevOps Assignment 6</h1>
    <h2>Highly Available Web Application</h2>
    <p>Deployed using AWS CI/CD Pipeline WITH Manoj GK</p>
    """

@app.route('/health')
def health():
    return "Healthy", 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
