job "devops-intern-nginx" {
  datacenters = ["dc1"]
  type        = "service"

  group "nginx" {
    count = 1
    shutdown_delay = "5s" 
       
    network {
      port "http" {
        to = 8080
      }
    }

    service {
      name     = "devops-intern-nginx"
      provider = "consul"
      port     = "http"

      check {
        name     = "nginx-health"
        type     = "http"
        path     = "/healthz"
        interval = "10s"
        timeout  = "2s"
      }
    }

    restart {
      attempts = 3
      interval = "5m"
      delay    = "15s"
      mode     = "fail"
    }
    reschedule {
  attempts       = 3
  interval       = "30m"
  unlimited      = false
  delay          = "15s"
  delay_function = "exponential"
  max_delay      = "5m"

    }

    update {
      max_parallel      = 1
      min_healthy_time  = "10s"
      healthy_deadline  = "3m"
      progress_deadline = "5m"
      auto_revert       = true
    }

    task "nginx" {
      driver = "docker"

      config {
        image = "ghcr.io/utypixels/devops-intern-final:latest"
        ports = ["http"]
      }

      resources {
        cpu    = 200
        memory = 128
      }
    }
  }
}
