#!/bin/bash

# Создание скрипта testfile.sh
cat > tasks/templates/testfile.sh << 'EOF'
#!/bin/bash

# Вывод списка всех файлов в текущем рабочем каталоге
echo "=== Список всех файлов в текущем каталоге ==="
ls -la

echo ""

# Вывод системной информации и версии выпуска ядра
echo "=== Системная информация и версия ядра ==="
uname -a

echo ""

# Вывод имени текущего пользователя
echo "=== Текущий пользователь ==="
whoami

echo ""

# Сохранение данных с главной страницы Финансового университета
echo "=== Сохранение главной страницы Финансового университета ==="
curl -L -s -o tasks/templates/prokaznov.txt https://www.fa.ru/

if [ $? -eq 0 ] && [ -s prokaznov.txt ]; then
    echo "Данные успешно сохранены в файл prokaznov.txt"
    echo "Размер файла: $(wc -c < tasks/templates/prokaznov.txt) байт"
else

    echo "Ошибка при загрузке страницы"
fi
EOF

# Делаем скрипт исполняемым
chmod +x tasks/templates/testfile.sh

echo "Скрипт testfile.sh успешно создан"