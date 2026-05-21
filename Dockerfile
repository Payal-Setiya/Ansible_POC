from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return "Hello from Jenkins Docker Ansible POC!"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
ubuntu@ip-172-31-29-69:~/jenkins-docker-ansible-poc$ cat Dockerfile
FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install -r requirements.txt

COPY . .

EXPOSE 5000

CMD ["python", "app.py"]
