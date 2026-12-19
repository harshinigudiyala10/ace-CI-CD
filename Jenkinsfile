pipeline {
    agent any

    environment {
        IMAGE = 'ace-ci-cd'
        CONTAINER = 'ace-ci-cd'
        BAR_FILE = 'CICD_APP.bar'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    docker build \
                      -t $IMAGE:$BUILD_NUMBER \
                      -t $IMAGE:latest .
                '''
            }
        }

        stage('Archive BAR') {
            steps {
                sh '''
                    docker create --name bar-$BUILD_NUMBER $IMAGE:$BUILD_NUMBER

                    docker cp bar-$BUILD_NUMBER:/home/aceuser/CICD_APP.bar CICD_APP.bar

                    docker rm bar-$BUILD_NUMBER
                '''

                archiveArtifacts artifacts: 'CICD_APP.bar'
            }
        }

        stage('Deploy Application') {
            steps {
                sh '''
                    docker rm -f $CONTAINER || true

                    docker run -d \
                      --name $CONTAINER \
                      --restart unless-stopped \
                      -p 7800:7800 \
                      -p 7600:7600 \
                      $IMAGE:$BUILD_NUMBER
                '''
            }
        }

        stage('Smoke Test') {
            steps {
                sh '''
                    for i in $(seq 1 30); do

                        if curl -sf -X POST \
                          -H "Content-Type: application/json" \
                          -d '{"hello":"ace"}' \
                          http://localhost:7800/ace_cicd_service; then

                            echo "Smoke test passed"
                            exit 0
                        fi

                        sleep 5
                    done

                    echo "Smoke test failed"
                    docker logs --tail 50 $CONTAINER
                    exit 1
                '''
            }
        }
    }

    post {
        always {
            sh 'docker image prune -f'
        }
    }
}
