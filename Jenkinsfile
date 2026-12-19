pipeline {

    agent any

    stages {
        stage('Increment Stage') {
            steps {
                script {
                    sh 'cd app && npm version minor --no-git-tag-version'
                    def matcher = readFile('app/package.json')  =~ '"version": "(.+)"'
                    def version = matcher[0][1]
                    matcher = null
                    env.IMAGE_VERSION = "$version-$BUILD_NUMBER"
                    echo "New version: ${env.IMAGE_VERSION}"
                }
            }
        }
    }
}