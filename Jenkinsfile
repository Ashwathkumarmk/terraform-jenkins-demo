
pipeline {
    agent any

    options {
        timestamps()
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Terraform project is ready'
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init'
            }
        }

        stage('Terraform Format') {
            steps {
                sh 'terraform fmt -check'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform plan -out=tfplan'
            }
        }

        stage('Terraform Apply') {
            steps {
                input message: 'Do you want to apply Terraform changes?',
                      ok: 'Apply'

                sh 'terraform apply -auto-approve tfplan'
            }
        }

        stage('Terraform Verify') {
            steps {
                sh 'terraform show'
                sh 'cat jenkins-terraform.txt'
            }
        }

        stage('Terraform Destroy') {
            steps {
                input message: 'Do you want to destroy Terraform resources?',
                      ok: 'Destroy'

                sh 'terraform destroy -auto-approve'
            }
        }
    }
}

