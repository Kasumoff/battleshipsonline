# API Документация "Battleships Online"

## 1. Общая информация

### 1.1 Базовый URL
```
Development: http://localhost:3001/api/v1
Production: https://api.battleships-online.com/v1
```

### 1.2 Аутентификация
API использует JWT (JSON Web Tokens) для аутентификации. Токен должен передаваться в заголовке:
```
Authorization: Bearer <jwt_token>
```

### 1.3 Формат ответов
Все ответы возвращаются в формате JSON:
```json
{
  "success": true,
  "message": "Описание результата",
  "data": { /* данные */ },
  "error": null
}
```

### 1.4 Коды ошибок
- `200` - Успешный запрос
- `201` - Ресурс создан
- `400` - Неверный запрос
- `401` - Не авторизован
- `403` - Доступ запрещен
- `404` - Ресурс не найден
- `429` - Превышен лимит запросов
- `500` - Внутренняя ошибка сервера

## 2. Аутентификация

### 2.1 Регистрация пользователя
```http
POST /api/v1/auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "username": "player123",
  "password": "securePassword123"
}
```

**Ответ:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "user": {
      "id": "user_id",
      "email": "user@example.com",
      "username": "player123"
    },
    "token": "jwt_token_here"
  }
}
```

### 2.2 Вход в систему
```http
POST /api/v1/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "securePassword123"
}
```

**Ответ:**
```json
{
  "success": true,
  "message": "Login successful",
  "data": {
    "user": {
      "id": "user_id",
      "email": "user@example.com",
      "username": "player123",
      "rating": 1000,
      "rank": "Beginner"
    },
    "token": "jwt_token_here"
  }
}
```

### 2.3 Выход из системы
```http
POST /api/v1/auth/logout
Authorization: Bearer <jwt_token>
```

### 2.4 Обновление токена
```http
POST /api/v1/auth/refresh
Authorization: Bearer <jwt_token>
```

### 2.5 Восстановление пароля
```http
POST /api/v1/auth/forgot-password
Content-Type: application/json

{
  "email": "user@example.com"
}
```

## 3. Пользователи

### 3.1 Получить профиль пользователя
```http
GET /api/v1/users/profile
Authorization: Bearer <jwt_token>
```

**Ответ:**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "user_id",
      "email": "user@example.com",
      "username": "player123",
      "avatar": "avatar_url",
      "rating": 1250,
      "rank": "Intermediate",
      "stats": {
        "gamesPlayed": 25,
        "gamesWon": 15,
        "winRate": 60.0,
        "accuracy": 65.5,
        "bestWinStreak": 5
      },
      "preferences": {
        "theme": "classic",
        "soundEnabled": true,
        "notificationsEnabled": true
      }
    }
  }
}
```

### 3.2 Обновить профиль
```http
PUT /api/v1/users/profile
Authorization: Bearer <jwt_token>
Content-Type: application/json

{
  "username": "newUsername",
  "avatar": "new_avatar_url"
}
```

### 3.3 Получить статистику
```http
GET /api/v1/users/stats
Authorization: Bearer <jwt_token>
```

### 3.4 Таблица лидеров
```http
GET /api/v1/users/leaderboard?type=rating&limit=10
```

**Параметры:**
- `type` - тип рейтинга: `rating`, `wins`, `winrate`
- `limit` - количество записей (по умолчанию: 10, максимум: 100)

**Ответ:**
```json
{
  "success": true,
  "data": {
    "leaderboard": [
      {
        "rank": 1,
        "username": "topPlayer",
        "rating": 1850,
        "gamesPlayed": 100,
        "winRate": 75.0
      }
    ],
    "total": 1000,
    "page": 1,
    "limit": 10
  }
}
```

### 3.5 Поиск пользователей
```http
GET /api/v1/users/search?query=player&limit=10
```

**Параметры:**
- `query` - поисковый запрос (минимум 2 символа)
- `limit` - количество результатов (по умолчанию: 10, максимум: 50)

## 4. Комнаты

### 4.1 Создать комнату
```http
POST /api/v1/rooms
Authorization: Bearer <jwt_token>
Content-Type: application/json

{
  "name": "My Game Room",
  "type": "private",
  "gameSettings": {
    "timeLimit": 30,
    "allowSpectators": false,
    "chatEnabled": true
  }
}
```

**Ответ:**
```json
{
  "success": true,
  "message": "Room created successfully",
  "data": {
    "room": {
      "id": "room_id",
      "code": "ABC123",
      "name": "My Game Room",
      "type": "private",
      "host": "user_id",
      "players": [],
      "maxPlayers": 2,
      "status": "waiting",
      "createdAt": "2024-01-01T00:00:00Z"
    }
  }
}
```

### 4.2 Получить список комнат
```http
GET /api/v1/rooms?type=public&status=waiting&limit=20
```

**Параметры:**
- `type` - тип комнаты: `public`, `private`
- `status` - статус: `waiting`, `playing`
- `limit` - количество записей (по умолчанию: 20, максимум: 100)

### 4.3 Получить информацию о комнате
```http
GET /api/v1/rooms/{roomId}
```

### 4.4 Присоединиться к комнате
```http
POST /api/v1/rooms/{roomId}/join
Authorization: Bearer <jwt_token>
```

**Ответ:**
```json
{
  "success": true,
  "message": "Successfully joined room",
  "data": {
    "room": {
      "id": "room_id",
      "code": "ABC123",
      "players": [
        {
          "id": "user_id",
          "username": "player123",
          "ready": false
        }
      ],
      "status": "waiting"
    }
  }
}
```

### 4.5 Покинуть комнату
```http
POST /api/v1/rooms/{roomId}/leave
Authorization: Bearer <jwt_token>
```

### 4.6 Быстрый поиск игры
```http
POST /api/v1/rooms/quick-match
Authorization: Bearer <jwt_token>
Content-Type: application/json

{
  "gameSettings": {
    "timeLimit": 30,
    "chatEnabled": true
  }
}
```

## 5. Игра

### 5.1 Расставить корабли
```http
POST /api/v1/games/{gameId}/ships
Authorization: Bearer <jwt_token>
Content-Type: application/json

{
  "ships": [
    {
      "type": "battleship",
      "size": 4,
      "positions": [
        {"x": 0, "y": 0},
        {"x": 1, "y": 0},
        {"x": 2, "y": 0},
        {"x": 3, "y": 0}
      ]
    }
  ]
}
```

### 5.2 Сделать ход
```http
POST /api/v1/games/{gameId}/move
Authorization: Bearer <jwt_token>
Content-Type: application/json

{
  "x": 5,
  "y": 3
}
```

**Ответ:**
```json
{
  "success": true,
  "data": {
    "result": "hit",
    "position": {"x": 5, "y": 3},
    "shipHit": {
      "id": "ship_id",
      "type": "cruiser",
      "sunk": false
    },
    "gameState": {
      "currentPlayer": "user_id",
      "status": "playing"
    }
  }
}
```

### 5.3 Получить состояние игры
```http
GET /api/v1/games/{gameId}/state
Authorization: Bearer <jwt_token>
```

### 5.4 Сдаться
```http
POST /api/v1/games/{gameId}/surrender
Authorization: Bearer <jwt_token>
```

## 6. Чат

### 6.1 Получить сообщения
```http
GET /api/v1/chat/{roomId}/messages?limit=50&offset=0
```

**Параметры:**
- `limit` - количество сообщений (по умолчанию: 50, максимум: 100)
- `offset` - смещение для пагинации

### 6.2 Отправить сообщение
```http
POST /api/v1/chat/{roomId}/messages
Authorization: Bearer <jwt_token>
Content-Type: application/json

{
  "message": "Hello everyone!",
  "type": "chat"
}
```

**Ответ:**
```json
{
  "success": true,
  "data": {
    "message": {
      "id": "message_id",
      "sender": "user_id",
      "senderName": "player123",
      "message": "Hello everyone!",
      "type": "chat",
      "timestamp": "2024-01-01T00:00:00Z"
    }
  }
}
```

### 6.3 Редактировать сообщение
```http
PUT /api/v1/chat/messages/{messageId}
Authorization: Bearer <jwt_token>
Content-Type: application/json

{
  "message": "Updated message"
}
```

### 6.4 Удалить сообщение
```http
DELETE /api/v1/chat/messages/{messageId}
Authorization: Bearer <jwt_token>
```

## 7. WebSocket API

### 7.1 Подключение
```javascript
const socket = io('http://localhost:3001', {
  auth: {
    token: 'jwt_token_here'
  }
});
```

### 7.2 События комнаты

#### Присоединиться к комнате
```javascript
socket.emit('join_room', {
  roomId: 'room_id'
});
```

#### Покинуть комнату
```javascript
socket.emit('leave_room', {
  roomId: 'room_id'
});
```

#### Слушать события
```javascript
socket.on('room_joined', (data) => {
  console.log('Joined room:', data.room);
});

socket.on('player_joined', (data) => {
  console.log('Player joined:', data.player);
});

socket.on('player_left', (data) => {
  console.log('Player left:', data.player);
});
```

### 7.3 События игры

#### Расставить корабли
```javascript
socket.emit('place_ships', {
  gameId: 'game_id',
  ships: shipsArray
});
```

#### Сделать ход
```javascript
socket.emit('make_move', {
  gameId: 'game_id',
  x: 5,
  y: 3
});
```

#### Слушать события игры
```javascript
socket.on('ships_placed', (data) => {
  console.log('Ships placed:', data);
});

socket.on('game_started', (data) => {
  console.log('Game started:', data);
});

socket.on('move_made', (data) => {
  console.log('Move made:', data);
});

socket.on('game_ended', (data) => {
  console.log('Game ended:', data);
});
```

### 7.4 События чата

#### Отправить сообщение
```javascript
socket.emit('send_message', {
  roomId: 'room_id',
  message: 'Hello!',
  type: 'chat'
});
```

#### Слушать сообщения
```javascript
socket.on('message_received', (data) => {
  console.log('Message:', data);
});

socket.on('typing_start', (data) => {
  console.log('User started typing:', data.user);
});

socket.on('typing_stop', (data) => {
  console.log('User stopped typing:', data.user);
});
```

## 8. Rate Limiting

### 8.1 Лимиты по endpoints
- **Аутентификация**: 5 запросов в минуту
- **API запросы**: 100 запросов в 15 минут
- **Создание комнат**: 10 запросов в 5 минут
- **Игровые действия**: 60 запросов в минуту
- **Чат**: 30 сообщений в минуту

### 8.2 Заголовки ответа
```http
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1640995200
```

## 9. Обработка ошибок

### 9.1 Формат ошибок
```json
{
  "success": false,
  "message": "Описание ошибки",
  "error": {
    "code": "VALIDATION_ERROR",
    "details": {
      "field": "email",
      "message": "Invalid email format"
    }
  }
}
```

### 9.2 Коды ошибок
- `VALIDATION_ERROR` - Ошибка валидации
- `AUTHENTICATION_ERROR` - Ошибка аутентификации
- `AUTHORIZATION_ERROR` - Ошибка авторизации
- `ROOM_NOT_FOUND` - Комната не найдена
- `ROOM_FULL` - Комната заполнена
- `GAME_NOT_FOUND` - Игра не найдена
- `INVALID_MOVE` - Неверный ход
- `NOT_YOUR_TURN` - Не ваш ход
- `RATE_LIMIT_EXCEEDED` - Превышен лимит запросов

## 10. Примеры использования

### 10.1 Полный цикл игры
```javascript
// 1. Регистрация
const registerResponse = await fetch('/api/v1/auth/register', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'player@example.com',
    username: 'player123',
    password: 'password123'
  })
});

// 2. Создание комнаты
const roomResponse = await fetch('/api/v1/rooms', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'Authorization': `Bearer ${token}`
  },
  body: JSON.stringify({
    name: 'My Game',
    type: 'private'
  })
});

// 3. WebSocket подключение
const socket = io('http://localhost:3001', {
  auth: { token }
});

socket.emit('join_room', { roomId: roomId });

// 4. Расстановка кораблей
socket.emit('place_ships', {
  gameId: gameId,
  ships: shipsArray
});

// 5. Игровой процесс
socket.emit('make_move', {
  gameId: gameId,
  x: 5,
  y: 3
});
```

### 10.2 Обработка ошибок
```javascript
try {
  const response = await fetch('/api/v1/rooms', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(roomData)
  });
  
  const data = await response.json();
  
  if (!data.success) {
    throw new Error(data.message);
  }
  
  return data.data;
} catch (error) {
  console.error('API Error:', error.message);
  // Обработка ошибки
}
```
