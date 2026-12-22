@Library('jenkins-shared-library') _

pipeline {

    agent any

    tools {
        nodejs "node"
    }

    stages {
        stage('Increment Version') {
            steps {
                incrementVersion('app')
            }
        }

        stage('Run Tests') {
            steps {
                runTests('app')
            }
        }

        stage('Build and Push Image') {
            steps {
                buildAndPushImage('kabdelhai/jenkins-exercise', 'DockerHub-Credentials')
            }
        }

        stage('Commit to Git') {
            steps {
                commitVersion('github.com/kabdelhai/jenkins-exercises.git', 'app', 'jenkins-access-all-repos-on-github', 'main')
            }
        }
    }
}