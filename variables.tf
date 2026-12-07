variable "github_owner" {
  description = "GitHub owner (personal account login)"
  type        = string
}

variable "collaborator_login" {
  description = "GitHub-логин коллаборатора, приглашаемого в учебный репозиторий"
  type        = string
}

variable "webhook_url" {
  description = "HTTPS URL приёмника webhook (учебный канал smee.io)"
  type        = string
  sensitive   = true
}

variable "github_token" {
  description = "GitHub PAT; передаётся через переменную окружения GITHUB_TOKEN (см. README), в terraform.tfvars не записывается"
  type        = string
  sensitive   = true
  default     = null
}
