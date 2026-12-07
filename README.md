# terraform-github

Учебный проект ПР13 «Инфраструктура как код»: Terraform управляет ресурсами GitHub личного аккаунта.

## Что управляется

| Ресурс | Что делает |
|---|---|
| `github_repository.lab` | публичный репозиторий `devops-terraform-lab` (auto_init, has_issues) |
| `github_branch_protection.main` | защита ветки `main`: 1 обязательное одобрение PR, сброс устаревших одобрений, правило действует и на администратора |
| `github_repository_collaborator.reviewer` | приглашение коллаборатора с правом `push` |
| `github_repository_webhook.events` | webhook на события `issues` и `pull_request` (HTTPS-приёмник, TLS-проверка включена) |

## Как воспользоваться

1. Установите Terraform ≥ 1.6 (<https://developer.hashicorp.com/terraform/install>).
2. Скопируйте файл переменных и подставьте свои значения вместо заглушек:

   ```sh
   cp terraform.tfvars.example terraform.tfvars
   ```

   - `github_owner` — ваш логин на GitHub;
   - `collaborator_login` — логин коллаборатора (для приглашения ревьюера);
   - `webhook_url` — HTTPS URL приёмника webhook (учебный канал можно получить на <https://smee.io>).

   Файл `terraform.tfvars` исключён из Git (`.gitignore`) — реальные значения хранятся только локально.

3. Создайте персональный токен (classic) с областью `public_repo` и передайте его провайдеру через переменную окружения (в файлы не записывать):

   ```sh
   read -r -s -p 'GitHub token: ' GITHUB_TOKEN
   printf '\n'
   export GITHUB_TOKEN
   ```

   Токен подхватывается провайдером автоматически; после занятия выполните `unset GITHUB_TOKEN`.

4. Инициализация и применение:

   ```sh
   terraform init      # установка провайдера integrations/github, создание .terraform.lock.hcl
   terraform fmt
   terraform validate
   terraform plan      # просмотрите план: имена, add/change/destroy
   terraform plan -out=lab.tfplan
   terraform apply lab.tfplan   # применение проверенного плана без повторного подтверждения
   ```

   Для новой инфраструктуры имя `devops-terraform-lab` должно быть свободно. Для существующей — нужен исходный `terraform.tfstate` либо `terraform import github_repository.lab devops-terraform-lab` (остальные ресурсы импортируются отдельно). Клонирование этого Git-репозитория состояние Terraform НЕ восстанавливает.

5. Посмотреть результат: `terraform state list`, `terraform output repository_url`.

## Замечания

- `terraform.tfstate` и сохранённые планы (`*.tfplan`) содержат сведения об инфраструктуре и не хранятся в Git.
- `.terraform.lock.hcl` фиксирует версию провайдера и контрольные суммы — хранится в Git.
- Удаление блока ресурса из HCL приводит к удалению ресурса при `apply` — перед применением всегда читайте план.
