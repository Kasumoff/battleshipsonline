# Архитектура системы "Battleships Online"

## 1. Общая архитектура

### 1.1 Диаграмма системы
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │   Backend       │    │   Database      │
│   (Browser)     │    │   (Node.js)     │    │   (MongoDB)     │
│                 │    │                 │    │                 │
│ ┌─────────────┐ │    │ ┌─────────────┐ │    │ ┌─────────────┐ │
│ │ Game UI     │ │◄──►│ │ REST API    │ │◄──►│ │ Users       │ │
│ │ (HTML/CSS/  │ │    │ │ (Express)   │ │    │ │ Rooms       │ │
│ │  JavaScript)│ │    │ │             │ │    │ │ Games       │ │
│ └─────────────┘ │    │ └─────────────┘ │    │ │ Stats       │ │
│                 │    │                 │    │ └─────────────┘ │
│ ┌─────────────┐ │    │ ┌─────────────┐ │    │                 │
│ │ WebSocket   │ │◄──►│ │ WebSocket   │ │    │                 │
│ │ Client      │ │    │ │ Server      │ │    │                 │
│ │ (Socket.io) │ │    │ │ (Socket.io) │ │    │                 │
│ └─────────────┘ │    │ └─────────────┘ │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## 2. Технологический стек

### 2.1 Backend
- **Node.js** (v18+) - серверная платформа
- **Express.js** - веб-фреймворк для REST API
- **Socket.io** - библиотека для real-time коммуникации
- **MongoDB** - NoSQL база данных
- **Mongoose** - ODM для работы с MongoDB
- **JWT** - аутентификация пользователей
- **Bcrypt** - хеширование паролей

### 2.2 Frontend
- **HTML5** - семантическая разметка
- **CSS3** - стилизация с использованием Grid и Flexbox
- **Vanilla JavaScript (ES6+)** - клиентская логика
- **Socket.io Client** - WebSocket клиент
- **PWA технологии** - для возможности установки как приложение

### 2.3 DevOps
- **Docker** - контейнеризация приложения
- **Docker Compose** - оркестрация сервисов
- **Nginx** - веб-сервер и reverse proxy
- **PM2** - менеджер процессов для Node.js

## 3. Структура проекта

### 3.1 Backend структура
```
backend/
├── src/
│   ├── controllers/     # HTTP контроллеры
│   ├── models/         # MongoDB модели
│   ├── services/       # Бизнес-логика
│   ├── middleware/     # Middleware функции
│   ├── routes/         # API маршруты
│   ├── socket/         # WebSocket обработчики
│   ├── utils/          # Утилиты
│   └── config/         # Конфигурация
├── tests/              # Тесты
├── docs/               # API документация
├── server.js           # Главный файл
└── package.json
```

### 3.2 Frontend структура
```
frontend/
├── public/
│   ├── index.html      # Главная страница
│   ├── css/            # Стили
│   ├── js/             # JavaScript
│   │   ├── components/ # UI компоненты
│   │   ├── services/   # Сервисы
│   │   ├── utils/      # Утилиты
│   │   └── state/      # Управление состоянием
│   └── assets/         # Статические ресурсы
└── package.json
```

## 4. Потоки данных

### 4.1 Создание игры
```
1. Пользователь → Frontend → POST /api/rooms
2. Frontend → Backend → RoomController.createRoom()
3. Backend → RoomService → Создание комнаты в БД
4. Backend → Frontend → Возврат данных комнаты
5. Frontend → WebSocket → join_room event
6. Backend → WebSocket → room_joined event
```

### 4.2 Игровой процесс
```
1. Игрок → Frontend → make_move event
2. Frontend → WebSocket → Backend
3. Backend → GameService → Обработка хода
4. Backend → Database → Обновление состояния
5. Backend → WebSocket → move_made event
6. Backend → WebSocket → Frontend (все игроки)
7. Frontend → UI → Обновление интерфейса
```

## 5. Безопасность

### 5.1 Аутентификация
- **JWT токены** для аутентификации
- **Bcrypt** для хеширования паролей
- **HTTPS** для шифрования трафика
- **CORS** настройки для защиты

### 5.2 Валидация
- **Input Validation** - проверка входящих данных
- **Game State Validation** - проверка игровых действий
- **Rate Limiting** - защита от DDoS атак

## 6. Масштабируемость

### 6.1 Горизонтальное масштабирование
- **Load Balancing** через Nginx
- **Database Sharding** для MongoDB
- **Redis** для кэширования и сессий
- **CDN** для статического контента

### 6.2 Микросервисная архитектура
- **Auth Service** - аутентификация
- **Game Service** - игровая логика
- **Chat Service** - система чата
- **Statistics Service** - статистика

## 7. Развертывание

### 7.1 Docker контейнеризация
```yaml
version: '3.8'
services:
  backend:
    build: ./backend
    ports: ["3001:3001"]
    depends_on: [mongo, redis]
  
  frontend:
    build: ./frontend
    ports: ["80:80"]
    depends_on: [backend]
  
  mongo:
    image: mongo:7.0
    volumes: [mongo_data:/data/db]
  
  redis:
    image: redis:alpine
    volumes: [redis_data:/data]
```

### 7.2 CI/CD Pipeline
```
Git Push → Build & Test → Deploy to Server
```

## 8. Мониторинг

### 8.1 Метрики
- **Performance** - время отклика, пропускная способность
- **Business** - количество игроков, игр
- **Errors** - количество ошибок
- **Resources** - CPU, память, диск

### 8.2 Логирование
- **Application Logs** - логи приложения
- **Access Logs** - логи доступа
- **Error Logs** - логи ошибок
- **Audit Logs** - логи аудита