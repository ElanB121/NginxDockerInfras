terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "~> 4.7"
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
    internal = 81
    external = 8181
  }
}

resource "docker_network" "validation-net" {
  name = "validation-net"
}
