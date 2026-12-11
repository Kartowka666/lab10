pipeline {
    agent any
    environment {
        CI = 'true'
        BROWSER = 'none'
    }
    stages {
        stage('Build') {
            steps {
                bat 'npm install'
            }
        }
        stage('Test') {
            steps {
                bat 'npm test'
            }
        }
        stage('Deliver') {
            steps {
                bat 'npm run build'
                withEnv(['JENKINS_NODE_COOKIE=dontKillMe']) {
                    bat 'start "" /B cmd /c "npm start"'
                }
                input message: 'Finished using the web site? (Click "Proceed" to continue)'
                bat '''
                    for /f "tokens=5" %%a in ('netstat -aon ^| findstr :3000 ^| findstr LISTENING') do taskkill /F /PID %%a
                    exit /b 0
                '''
            }
        }
    }
}