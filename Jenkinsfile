pipeline {
    agent any

    triggers {
        // Check GitHub for new commits every 2 minutes
        pollSCM('H/2 * * * *')
    }

    options {
        buildDiscarder(logRotator(numToKeepStr: '10'))
        disableConcurrentBuilds()
        timestamps()
    }

    environment {
        REG_NO    = 'FA23-BSE-188'
        APP_NAME  = 'shopcalc-188'
        APP_PORT  = '8188'
        IMAGE_TAG = "${APP_NAME}:${BUILD_NUMBER}"
    }

    stages {
        stage('Build') {
            steps {
                sh 'mvn -B clean compile'
            }
        }

        stage('Test') {
            steps {
                sh 'mvn -B test'
            }
            post {
                always {
                    junit 'target/surefire-reports/*.xml'
                }
            }
        }

        stage('Package') {
            steps {
                sh 'mvn -B package -DskipTests'
                archiveArtifacts artifacts: 'target/shopcalc.jar', fingerprint: true
            }
        }

        stage('Docker Image') {
            steps {
                sh 'docker build -t ${IMAGE_TAG} -t ${APP_NAME}:latest .'
            }
        }

        stage('Approve') {
            steps {
                timeout(time: 10, unit: 'MINUTES') {
                    input message: "Deploy ${IMAGE_TAG} to port ${APP_PORT}?", ok: 'Deploy'
                }
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f ${APP_NAME} || true
                    docker run -d --name ${APP_NAME} \
                        --restart unless-stopped \
                        -e REG_NO=${REG_NO} \
                        -p ${APP_PORT}:8080 \
                        ${IMAGE_TAG}
                '''
            }
        }

        stage('Smoke Test') {
            steps {
                sh '''
                    # wait for the app to come up (max 30 s)
                    for i in $(seq 1 15); do
                        curl -sf http://localhost:${APP_PORT}/health && break
                        sleep 2
                    done

                    # score(x) = 10x + 6
                    check() {
                        got=$(curl -sf "http://localhost:${APP_PORT}/score?x=$1" | tr -d '[:space:]')
                        echo "score($1) = $got (expected $2)"
                        [ "$got" = "$2" ] || { echo "SMOKE TEST FAILED for x=$1"; exit 1; }
                    }
                    check 5 56
                    check 12 126
                '''
            }
        }
    }

    post {
        success {
            echo "SUCCESS: ${IMAGE_TAG} deployed and verified on port ${APP_PORT} (build #${BUILD_NUMBER})"
        }
        failure {
            echo "FAILURE: build #${BUILD_NUMBER} failed - check the stage log above (a failure before Deploy leaves the running version unchanged)"
        }
        always {
            sh 'docker image prune -f'
        }
    }
}
