pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                git 'https://github.com/fbf-57/As1.git'
            }
        }

        stage('Run Script') {
            steps {
                sh 'chmod +x script.sh'
                sh './script.sh'
            }
        }

        stage('Deploy') {
            steps {
                sh 'mkdir -p /tmp/jenkins-deploy'
                sh 'cp -r report/* /tmp/jenkins-deploy/'
            }
        }
    }

    post {
        success {
            mail to: 'your-email@gmail.com',
                 subject: "SUCCESS: Job ${env.JOB_NAME}",
                 body: "Build succeeded! Report deployed."
        }

        failure {
            mail to: 'your-email@gmail.com',
                 subject: "FAILURE: Job ${env.JOB_NAME}",
                 body: "Build failed. Check Jenkins."
        }
    }
}
