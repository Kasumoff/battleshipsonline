#!/bin/bash

# 🚢 Battleships Online - Git Setup Commands
# Выполните эти команды после установки Git

echo "🔧 Настройка Git репозитория для Battleships Online..."

# Проверка установки Git
if ! command -v git &> /dev/null; then
    echo "❌ Git не установлен. Установите Git сначала:"
    echo "   Ubuntu/Debian: sudo apt install git"
    echo "   CentOS/RHEL: sudo yum install git"
    echo "   macOS: brew install git"
    exit 1
fi

echo "✅ Git найден: $(git --version)"

# Инициализация репозитория
echo "📦 Инициализация Git репозитория..."
git init

# Настройка пользователя (если не настроен)
if [ -z "$(git config --global user.name)" ]; then
    echo "⚙️ Настройте Git пользователя:"
    echo "   git config --global user.name 'Ваше Имя'"
    echo "   git config --global user.email 'ваш@email.com'"
    echo ""
    read -p "Введите ваше имя: " username
    read -p "Введите ваш email: " email
    git config --global user.name "$username"
    git config --global user.email "$email"
fi

echo "👤 Git пользователь: $(git config --global user.name) <$(git config --global user.email)>"

# Добавление файлов
echo "📁 Добавление файлов в Git..."
git add .

# Первый коммит
echo "💾 Создание первого коммита..."
git commit -m "🎉 Initial commit: Complete UI interface with ship placement logic

✅ Features implemented:
- 🎨 Modern responsive UI design
- 🚢 Ship placement logic with validation
- 💬 Chat system with sidebar
- 🎯 Dynamic game mode switching
- 🔄 Modal confirmations
- 🎨 Font Awesome icons
- 📱 Mobile-friendly adaptive design

📋 Documentation included:
- Technical specification
- Architecture design
- API documentation
- UI mockups and designs
- Development plan"

# Создание основной ветки
echo "🌿 Создание основной ветки main..."
git branch -M main

echo ""
echo "✅ Git репозиторий готов!"
echo ""
echo "🌐 Следующие шаги для GitHub:"
echo "1. Создайте репозиторий на https://github.com"
echo "2. Выполните команды:"
echo "   git remote add origin https://github.com/ВАШ_USERNAME/battleships-online.git"
echo "   git push -u origin main"
echo ""
echo "📖 Подробная инструкция в файле GIT_SETUP_INSTRUCTIONS.md"
