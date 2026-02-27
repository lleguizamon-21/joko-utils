pipeline {
    agent any

    stages {
        stage('Build Project') {
            steps {
                // Compilación de la aplicación
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Deploy with Ansible') {
            // Esta etapa solo corre si la anterior (Build) termina en éxito
            steps {
                dir('/var/jenkins_home/ansible-cd') {

                    sh 'cp ${WORKSPACE}/target/joko-utils-0.6.9.jar ./target/'
                    
                    // Invocamos el playbook
                    sh 'ansible-playbook -i inventory.yml deploy.yml'
                }
            }
        }
    }
    
    post {
        always {
            echo 'Finalizando proceso de CI/CD'
        }
    }
}
