# Jenkins pipeline for a Node.js app

This is my work for the Jenkins module of the TechWorld with Nana DevOps bootcamp. The Node.js app comes from the course. I wrote the Dockerfile, the Jenkinsfile and the shared library.

On each build, the pipeline:

1. bumps the app version
2. runs the tests, and stops if they fail
3. builds a Docker image and pushes it to Docker Hub
4. commits the new version back to this repo

I first wrote everything in one Jenkinsfile, then moved the steps to a shared library so other projects can use them: [jenkins-shared-library](https://github.com/kabdelhai/jenkins-shared-library)

## Run the app

```bash
docker build -t jenkins-exercise .
docker run -d -p 3000:3000 jenkins-exercise
```

Open http://localhost:3000

## Notes

- Jenkins pushes commits to this repo, so run `git pull --rebase` before pushing your own changes.
