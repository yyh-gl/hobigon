# Cloud Run Job形式の通知バッチが共通で使用するサービスアカウント。
# ジョブごとに分離せず1つに集約する方針。
# 権限はプロジェクト全体には付与せず、modules/cloud_run_batch_job内でシークレット・Job単位に付与する。
resource "google_service_account" "batch_notifier" {
  project      = var.project
  account_id   = "hobigon-batch-notifier"
  display_name = "Hobigon batch notifier"
  description  = "Cloud Run Job形式の通知バッチが共通で使用するサービスアカウント"
}
