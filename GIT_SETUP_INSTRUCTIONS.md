# 🔧 Инструкция по настройке Git и GitHub

## 📋 Необходимые шаги

Для размещения проекта на GitHub нужно выполнить следующие шаги:

## 1. 🔧 Установка Git

### **Linux (Ubuntu/Debian):**
```bash
sudo apt update
sudo apt install git
```

### **Linux (CentOS/RHEL):**
```bash
sudo yum install git
# или для новых версий
sudo dnf install git
```

### **macOS:**
```bash
# Через Homebrew
brew install git

# Или через Xcode Command Line Tools
xcode-select --install
```

### **Windows:**
- Скачайте Git с официального сайта: https://git-scm.com/download/win
- Установите с настройками по умолчанию

## 2. ⚙️ Настройка Git

После установки Git настройте свои данные:

```bash
git config --global user.name "Ваше Имя"
git config --global user.email "ваш@email.com"
```

## 3. 🔑 Настройка GitHub

### **Создайте аккаунт GitHub:**
1. Перейдите на https://github.com
2. Зарегистрируйтесь или войдите в аккаунт

### **Настройте SSH ключи (рекомендуется):**

#### Генерация SSH ключа:
```bash
ssh-keygen -t ed25519 -C "ваш@email.com"
```

#### Добавление ключа в ssh-agent:
```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

#### Копирование публичного ключа:
```bash
cat ~/.ssh/id_ed25519.pub
```

#### Добавление ключа в GitHub:
1. Откройте GitHub → Settings → SSH and GPG keys
2. Нажмите "New SSH key"
3. Вставьте скопированный ключ
4. Сохраните

## 4. 📦 Инициализация проекта

После установки Git выполните в папке проекта:

```bash
# Инициализация Git репозитория
git init

# Добавление всех файлов
git add .

# Первый коммит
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
git branch -M main
```

## 5. 🌐 Создание GitHub репозитория

### **Через веб-интерфейс GitHub:**
1. Откройте https://github.com
2. Нажмите "New repository"
3. Введите название: `battleships-online`
4. Добавьте описание: `🚢 Modern multiplayer Battleships game with AI`
5. Выберите "Public" или "Private"
6. НЕ добавляйте README, .gitignore, license (у нас уже есть)
7. Нажмите "Create repository"

### **Через GitHub CLI (если установлен):**
```bash
gh repo create battleships-online --public --description "🚢 Modern multiplayer Battleships game with AI"
```

## 6. 🚀 Отправка кода на GitHub

После создания репозитория на GitHub:

```bash
# Добавление удаленного репозитория
git remote add origin https://github.com/ВАШ_USERNAME/battleships-online.git

# Или через SSH (если настроен)
git remote add origin git@github.com:ВАШ_USERNAME/battleships-online.git

# Отправка кода
git push -u origin main
```

## 7. 📝 Дальнейшая работа

### **Для коммитов в процессе разработки:**
```bash
# Добавление изменений
git add .

# Коммит с описанием
git commit -m "✨ Add feature: описание изменений"

# Отправка на GitHub
git push
```

### **Рекомендуемые префиксы для коммитов:**
- `✨ feat:` - новая функциональность
- `🐛 fix:` - исправление ошибок
- `📝 docs:` - обновление документации
- `🎨 style:` - изменения стилей/UI
- `♻️ refactor:` - рефакторинг кода
- `⚡ perf:` - улучшение производительности
- `✅ test:` - добавление тестов
- `🔧 chore:` - изменения конфигурации

## 📁 Структура проекта для Git

```
battleships-online/
├── 📋 Документация
│   ├── README.md
│   ├── TECHNICAL_SPECIFICATION.md
│   ├── ARCHITECTURE.md
│   ├── API_DOCUMENTATION.md
│   └── ...
├── 🎨 Интерфейс
│   ├── game-interface-mockup.html
│   ├── mobile-interface-mockup.html
│   └── ...
├── ⚙️ Конфигурация
│   ├── .gitignore
│   ├── docker-compose.yml
│   └── env.example
└── 📝 Дополнительная документация
    ├── AI_SPECIFICATION.md
    ├── SHIP_PLACEMENT_LOGIC.md
    └── ...
```

## ✅ Готовность к Git

Проект готов к размещению на GitHub:
- [x] Создан .gitignore файл
- [x] Обновлен README.md
- [x] Вся документация готова
- [x] Интерфейс полностью функционален
- [x] Код структурирован и прокомментирован

## 🎯 После размещения на GitHub

1. **Создайте Issues** для планирования Backend разработки
2. **Используйте Branches** для новых функций
3. **Создавайте Pull Requests** для код-ревью
4. **Добавьте GitHub Actions** для CI/CD
5. **Настройте GitHub Pages** для демо интерфейса

---

**🔧 Следуйте этой инструкции для размещения проекта на GitHub!**

После установки Git и создания репозитория мы сможем продолжить разработку с полным контролем версий.
