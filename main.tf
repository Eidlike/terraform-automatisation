terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.5.0"
    }
  }
}

provider "docker" {}

# Image nginx
resource "docker_image" "nginx" {
  name         = var.docker_image_name
  keep_locally = true
}

# Image curl
resource "docker_image" "curl" {
  name = "appropriate/curl"
}

# Réseau Docker
resource "docker_network" "nginx_network" {
  name = "nginx-network"
}

# Container nginx
resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  ports {
    internal = var.internal_port
    external = var.external_port
  }

  networks_advanced {
    name = docker_network.nginx_network.name
  }
}

# exo 06

resource "docker_container" "client" {

  for_each = toset(var.server_names)

  name  = "server-${each.value}"
  image = docker_image.curl.image_id

  command = [
    "sh",
    "-c",
    "curl http://nginx:80 && sleep 30"
  ]

  networks_advanced {
    name = docker_network.nginx_network.name
  }

  depends_on = [
    docker_container.nginx
  ]
}


 # exo 5

resource "docker_container" "client" { 
  count = var.client_count

  name  = "client-${count.index}"
  image = docker_image.curl.image_id

  command = [
    "sh",
    "-c",
    "curl http://nginx/ && sleep 30"
  ]

  networks_advanced {
    name = docker_network.nginx_network.name
  }

  depends_on = [
    docker_container.nginx
  ]
}



resource "null_resource" "test_nginx" {

  depends_on = [docker_container.nginx]

  provisioner "local-exec" {
    command = "curl http://localhost:${var.external_port} | findstr Welcome"
  }
}