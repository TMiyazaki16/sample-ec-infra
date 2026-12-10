variable "project_id" {
  description = "GCP プロジェクト ID"
  type        = string
  default     = "ec-site-handson"
}

variable "region" {
  description = "リソースを配置するリージョン"
  type        = string
  default     = "asia-northeast1"
}

variable "github_owner" {
  description = "信頼する GitHub のオーナー"
  type        = string
  default     = "TMiyazaki16"
}

variable "github_repositories" {
  description = "デプロイ用サービスアカウントを作るリポジトリ（キーはサービスアカウント ID の一部になる）"
  type        = map(string)
  default = {
    front = "sample-ec-frontend"
    back  = "sample-ec-backend"
  }
}

variable "domain" {
  description = "Cloud DNS で管理するルートドメイン"
  type        = string
  default     = "tmiyazaki-works.com"
}

variable "dns_zone_name" {
  description = "Cloud DNS マネージドゾーンのリソース名（envs/prod からも同じ名前で参照する）"
  type        = string
  default     = "tmiyazaki-works-zone"
}

variable "tfstate_bucket_name" {
  description = "Terraform の state を置くバケットの名前（backend.hcl の bucket と一致させる）"
  type        = string
  default     = "ec-site-handson-tfstate"
}

variable "tfstate_bucket_location" {
  description = "state バケットのロケーション"
  type        = string
  default     = "ASIA-NORTHEAST1"
}
