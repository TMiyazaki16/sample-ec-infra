terraform {
  required_version = ">= 1.11.0"

  # state は GCS に置く。バケットは同じ構成の tfstate_bucket.tf が作っている。
  # 値は backend.hcl から渡す（backend.hcl.example 参照）。
  backend "gcs" {}

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}
