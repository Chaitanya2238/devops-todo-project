pipeline {
    agent any
    environment {
        DOCKERHUB_CREDENTIALS = credentials('dockerhub-creds')
        DOCKER_IMAGE_NAME = "chaitanya2238/todo-app"
    }
    stages {
        stage('Setup Environment') {
            steps {
                sh '''
                    apt-get update
                    apt-get install -y apt-transport-https ca-certificates curl gnupg lsb-release
                    curl -fsSL https://download.docker.com/linux/debian/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
                    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/debian $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null
                    apt-get update
                    apt-get install -y docker-ce-cli
                '''
            }
        }
        stage('Checkout from GitHub') {
            steps {
                git branch: 'main', url: 'https://github.com/Chaitanya2238/devops-todo-project.git'
            }
        }
        stage('Build Docker Image') {
            steps {
                script {
                    // Build the image and tag it with the build number and "latest"
                    sh "docker build -t ${DOCKER_IMAGE_NAME}:${BUILD_NUMBER} ."
                    sh "docker tag ${DOCKER_IMAGE_NAME}:${BUILD_NUMBER} ${DOCKER_IMAGE_NAME}:latest"
                }
            }
        }
        stage('Push Image to Docker Hub') {
            steps {
                // Log in to Docker Hub using the stored credentials and push the image
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', passwordVariable: 'DOCKER_PASS', usernameVariable: 'DOCKER_USER')]) {
                    sh "echo $DOCKER_PASS | docker login -u $DOCKER_USER --password-stdin"
                    sh "docker push ${DOCKER_IMAGE_NAME}:${BUILD_NUMBER}"
                    sh "docker push ${DOCKER_IMAGE_NAME}:latest"
                }
            }
        }
        stage('Deploy with Ansible') {
            steps {
                sh '''
                    apt-get update
                    apt-get install -y ansible
                '''
                // Use the stored EC2 SSH key to connect and run the playbook
                sshagent(['ec2-ssh-key']) {
                    sh "ansible-playbook ansible/playbook.yml -i ansible/inventory.ini"
                }
            }
        }
    }
}