# main.tf

provider "null" {}

# Create Minikube cluster
resource "null_resource" "minikube_cluster" {
  provisioner "local-exec" {
    command = <<EOT
      minikube start --driver=docker --cpus=2 --memory=4096 --kubernetes-version=v1.28.0
    EOT
  }
}