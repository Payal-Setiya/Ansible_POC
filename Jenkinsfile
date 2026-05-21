pipeline {
    agent any

    stages {
        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t flask-poc:latest .'
            }
        }

        stage('Test Docker Image') {
            steps {
                sh '''
                docker rm -f flask-test || true
                docker run -d --name flask-test -p 5001:5000 flask-poc:latest
                sleep 5
                curl http://localhost:5001
                docker rm -f flask-test
                '''
            }
        }

        stage('Deploy Using Ansible') {
            steps {
                sh 'ansible-playbook -i ansible/inventory.ini ansible/deploy.yml'
            }
        }
    }
}
