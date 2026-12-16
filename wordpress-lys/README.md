# WordPress Lys

WordPress працює через PHP-FPM, Nginx приймає HTTP та HTTPS, а MySQL 8.4 зберігає стан. Порти 80 і 443 публікуються тільки на loopback хоста.

1. Запустіть Docker Engine з Compose v2 або Docker Desktop у режимі Linux containers.
2. Виконайте bash run_rgr.sh. На Lubuntu скрипт використовує openssl і curl. Він створить локальні .env та сертифікат, якщо ці файли відсутні.
3. Для браузера додайте 127.0.0.1 andrii-lys.local у файл hosts. На Linux це /etc/hosts, на Windows — C:\Windows\System32\drivers\etc\hosts.
4. Відкрийте https://andrii-lys.local/ і пройдіть майстер WordPress. Сертифікат самопідписний. Для перевірки CLI скрипт передає його прямо в curl як довірений.
5. Для діагностики виконайте docker compose ps, docker compose logs --tail=100 і docker compose exec -T webserver-lys nginx -t.
6. Після перевірки виконайте docker compose down. Іменовані томи з даними збережуться.

Потрібні вільні порти 80 та 443. .env і файли сертифіката виключені з Git. У свіжому клоні створіть їх запуском скрипту. Секрети в уже ініціалізованій MySQL змінюють безпосередньо в СУБД разом зі зміною налаштувань застосунку.
