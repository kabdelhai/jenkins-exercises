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

        stage('Build and Push Image') {
            steps {
                withCredentials([usernamePassword(credentialsId:'DockerHub-Credentials',usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                 sh "docker build -t kabdelhai/jenkins-exercise:${env.IMAGE_VERSION} ."
                 sh 'echo $PASS | docker login -u $USER --password-stdin'
                 sh "docker push kabdelhai/jenkins-exercise:${env.IMAGE_VERSION}"
               }
            }
        }

        stage('Commit to git') {
             steps {
                  withCredentials([usernamePassword(credentialsId: 'jenkins-access-all-repos-on-github', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                    sh 'git config user.name "jenkins"'
                    sh 'git config user.email "jenkins@example.com"'
                    sh 'git remote set-url origin https://$USER:$PASS@github.com/kabdelhai/jenkins-exercises.git'
                    sh 'git add app/package.json'
                    sh 'git commit -m "ci: version bump"'
                    sh 'git push origin HEAD:main'
              }
            }
        }
    }
}