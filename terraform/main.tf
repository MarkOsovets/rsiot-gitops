terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "kind-gitops-lab"
}

variable "namespace" {
  type    = string
  default = "gitops21"
}

variable "app" {
  type    = string
  default = "telemetry"
}

variable "port" {
  type    = number
  default = 8101
}

variable "replicas" {
  type    = number
  default = 2
}

locals {
  labels = {
    "org.bstu.course"  = "RSIOT"
    "org.bstu.variant" = "21"
    "org.bstu.slug"    = "230239-v21"
  }
}

resource "kubernetes_namespace" "stand" {
  metadata {
    name   = var.namespace
    labels = local.labels
  }
}

resource "kubernetes_config_map" "variant" {
  metadata {
    name      = "variant-config"
    namespace = kubernetes_namespace.stand.metadata[0].name
    labels    = local.labels
  }

  data = {
    variant  = "21"
    tool     = "terraform"
    app      = var.app
    port     = tostring(var.port)
    replicas = tostring(var.replicas)
  }
}

output "namespace" {
  value = kubernetes_namespace.stand.metadata[0].name
}
