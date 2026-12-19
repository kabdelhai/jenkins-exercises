pipeline {

    agent any

    tools {
        nodejs "node"
    }

    stages {
        stage('Increment Stage') {
            steps {
                script {
                    dir('app') {
                        sh 'npm version minor --no-git-tag-version'
                        def matcher = readFile('package.json')  =~ '"version": "(.+)"'
                        def version = matcher[0][1]
                        matcher = null
                        env.IMAGE_VERSION = "$version-$BUILD_NUMBER"
                        echo "New version: ${env.IMAGE_VERSION}"
                    }
                }
            }
        }

        stage('Run Tests') {
                    steps {
                        dir('app') {
                            sh 'npm install'
                            sh 'npm run test'
                        }
                    }
                }
    }
}