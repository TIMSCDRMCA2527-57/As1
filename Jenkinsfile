pipeline {
    agent any

    stages {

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
                 body: "Build succeeded!"
        }

        failure {
            mail to: 'your-email@gmail.com',
                 subject: "FAILURE: Job ${env.JOB_NAME}",
                 body: "Build failed!"
        }
    }
}
