terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.7"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_image" "alpine_linux" {
  name = "alpine:latest"
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "web"
  networks_advanced {
    name = docker_network.validation_net.name
  }
  ports {
    internal = 80
    external = 8080
  }
  volumes {
    host_path      = abspath("${path.module}/index.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }
}

resource "docker_container" "alpine_linux" {
  image = docker_image.alpine_linux.image_id
  name  = "test-client"
  networks_advanced {
    name = docker_network.validation_net.name
  }
  command    = ["sh", "-c", "sleep 300"]
  depends_on = [docker_container.nginx]

  /*
  lifecycle {
    action_trigger {
      events  = [after_create]
      actions = [action.docker_exec.http_test]
    }
  }
  */
}

resource "docker_network" "validation_net" {
  name = "validation_net"
}

/*
action "docker_exec" "http_test" {
  config {
    container = docker_container.alpine_linux.name
    command   = ["wget", "-qO-", "http://web"]
  }
}
*/
