pipeline {
    agent any

    environment {
        DOCKERHUB_USER = 'daksha18'
        IMAGE_NAME = "${env.DOCKERHUB_USER}/daksh-image"
    }

    stages {

        stage('Daksh - Build Docker Image') {
            steps {
                bat "docker build -t ${IMAGE_NAME}:latest ."
            }
        }

        stage('Daksh - Login to Dockerhub') {
            steps {
                withCredentials([string(credentialsId: 'dockerhub-pass', variable: 'DOCKERHUB_PASS')]) {
                    bat "echo %DOCKERHUB_PASS% | docker login -u ${DOCKERHUB_USER} --password-stdin"
                }
            }
        }

        stage('Daksh - Push image to Dockerhub') {
            steps {
                bat "docker push ${IMAGE_NAME}:latest"
            }
        }
    }
}

