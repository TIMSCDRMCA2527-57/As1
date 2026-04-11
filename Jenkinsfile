pipeline {
    agent any

    stages {

        stage('Run Script') {
            steps {
                bat 'script.bat'
            }
        }

        stage('Deploy') {
            steps {
                bat 'mkdir C:\\jenkins-deploy'
                bat 'xcopy report C:\\jenkins-deploy\\ /E /I /Y'
            }
        }
    }

    post {
        success {
            mail to: 'your-email@gmail.com',
                 subject: "SUCCESS: Job ${env.JOB_NAME}",
                 body: "Build successful. Report deployed."
        }

        failure {
            mail to: 'your-email@gmail.com',
                 subject: "FAILURE: Job ${env.JOB_NAME}",
                 body: "Build failed."
        }
    }
}
