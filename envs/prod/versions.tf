terraform {
  required_version = ">= 1.11.0"

  # state は GCS に置く。バケットは envs/prod-bootstrap が作っており、この構成を
  # destroy しても消えない。値は backend.hcl から渡す（backend.hcl.example 参照）。
  backend "gcs" {}

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}
