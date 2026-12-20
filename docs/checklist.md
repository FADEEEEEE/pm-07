# Фактическая проверка — GitHub Actions run #50559523542

Среда: hosted runner Ubuntu 22.04, MySQL 8.0.46. Успешный workflow: https://github.com/FADEEEEEE/pm-07/actions/runs/50559523542.

- [x] MySQL CLI, версия 8.0.46.
- [x] Контроль books / readers / book_issues: COUNT=4, SUM(id)=10, SUM(amount)=100.
- [x] Роли: readonly INSERT/DELETE отклонены; app_user CREATE TABLE/CREATE USER отклонены.
- [x] Ручной mysqldump сохранён вместе с SHA-256.
- [x] Восстановление pm07_v01_restore: агрегаты и записи id=1 совпали.
- [x] run.sh завершился успешно, журнал и дамп созданы; контрольная сумма OK.
- [x] Контролируемый отказ: код 2, в журнале присутствует ERROR.
- [x] Cron фактически запустил backup; SHA-256 OK.
- [x] Итоговое расписание cron: ежедневно в 03:00.
- [x] Протоколы и артефакты приложены в results/.
- [ ] DBeaver GUI: не выполнялся на hosted runner.
- [ ] Учебная VM Synergy: не запускалась в этой среде.
