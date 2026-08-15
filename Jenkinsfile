pipeline {
    agent any

    options {
        timeout(time: 5, unit: 'MINUTES')
        disableConcurrentBuilds()
    }

    stages {
        stage ('Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/yy182460-star/Project-1.git'
            }
        }

        stage ('Install Dependencies') {
            steps {
                sh '''
                cd server/
                npm install
                '''
            }
        }

        stage ('Docker Build') {
            steps {
                sh '''
                docker build -t my-app:v1 .
                docker tag my-app:v1 9019966311/devops:v1
                '''
            }
        }

        stage ('Docker Push') {
            steps {
                sh '''
                docker login -u 9019966311 -p dckr_pat_J4uXagO0Qz-_NOGH7fgNgP0uw3E
                docker push 9019966311/devops:v1
                '''
            }
        }

        stage ('Terraform Apply') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'ba703384-45c6-42d5-8b9a-4b4bcb95ec1f', usernameVariable: 'AWS_ACCESS_KEY_ID', passwordVariable: 'AWS_SECRET_ACCESS_KEY')]) {
                    sh '''
                    terraform init
                    terraform apply -auto-approve
                    '''
            }
        }
    }
}
}
