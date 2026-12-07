# terraform-github

Учебный проект ПР13 «Инфраструктура как код»: Terraform управляет ресурсами GitHub личного аккаунта.

## Что управляется

| Ресурс | Что делает |
|---|---|
| `github_repository.lab` | публичный репозиторий `devops-terraform-lab` (auto_init, has_issues) |

Примечание: в ходе работы средствами Terraform также создавались и настраивались правило защиты ветки `main` (обязательное одобрение PR, сброс устаревших одобрений, действие на администратора), коллаборатор с правом `push` и webhook на события `issues`/`pull_request`; эти временные ресурсы удалены при очистке (блоки убраны из HCL и применены), репозиторий сохранён.

## Как воспользоваться

1. Установите Terraform ≥ 1.6 (<https://developer.hashicorp.com/terraform/install>).
2. Скопируйте файл переменных и подставьте своё значение вместо заглушки:

   ```sh
   cp terraform.tfvars.example terraform.tfvars
   ```

   - `github_owner` — ваш логин на GitHub.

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

   Для новой инфраструктуры имя `devops-terraform-lab` должно быть свободно. Для существующей — нужен исходный `terraform.tfstate` либо `terraform import github_repository.lab devops-terraform-lab`. Клонирование этого Git-репозитория состояние Terraform НЕ восстанавливает.

5. Посмотреть результат: `terraform state list`, `terraform output repository_url`.

## Замечания

- `terraform.tfstate` и сохранённые планы (`*.tfplan`) содержат сведения об инфраструктуре и не хранятся в Git.
- `.terraform.lock.hcl` фиксирует версию провайдера и контрольные суммы — хранится в Git.
- Удаление блока ресурса из HCL приводит к удалению ресурса при `apply` — перед применением всегда читайте план.
