resource "local_file" "jenkins_demo" {
  filename = "${path.module}/jenkins-terraform.txt"
  content  = var.file_content
}
