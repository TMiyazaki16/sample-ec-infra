# Terraform の state を置くバケット。
#
# この state 自身もここに入る（自分を作ったリソースを自分で記録する循環になる）が、
# envs/prod-bootstrap は destroy しない前提なので実害はない。envs/prod は平時 destroy する
# 運用のため、その state 置き場を envs/prod 側に持たせることはできず、ここに置いている。
#
# storage.googleapis.com の有効化は envs/prod/apis.tf が管理している。同じ API を 2 つの
# state から管理すると互いに上書きし合うため、ここでは重複して定義しない。

resource "google_storage_bucket" "tfstate" {
  name     = var.tfstate_bucket_name
  location = var.tfstate_bucket_location

  # 誤って上書き・削除した state を戻せるようにする
  versioning {
    enabled = true
  }

  # 非現行バージョンが無制限に貯まるのを防ぐ。10 世代あれば巻き戻しには十分
  lifecycle_rule {
    condition {
      num_newer_versions = 10
    }
    action {
      type = "Delete"
    }
  }

  # state は平文で機密を含みうるため、公開経路を塞ぎ ACL も使わせない
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  # 中身が残っていても消せる SPA 用バケット（modules/storage）とは逆に、
  # 空でない限り削除できないままにする（force_destroy は既定の false）

  lifecycle {
    prevent_destroy = true
  }
}
