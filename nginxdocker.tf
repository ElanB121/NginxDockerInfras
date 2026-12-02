terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_image" "alpine_linux" {
  name = alpine:latest"
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name = "web"
  ports {
    internal = 80
    external = 8080
  }
}

resource "docker_container" "alpine_linux" {
  image = docker_image.alpine_linux.image_id
  name = "test-client"
  ports {
    internal = 80
    external = 8080
  }
}

