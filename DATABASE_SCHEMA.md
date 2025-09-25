# Структура базы данных "Battleships Online"

## 1. Обзор

База данных построена на MongoDB с использованием Mongoose ODM. Включает 7 основных коллекций для хранения данных пользователей, игр, комнат и статистики.

## 2. Коллекции

### 2.1 Users (Пользователи)

```javascript
{
  _id: ObjectId,                    // Уникальный идентификатор
  email: String,                    // Email (уникальный)
  username: String,                 // Имя пользователя
  passwordHash: String,             // Хеш пароля (bcrypt)
  avatar: String,                   // URL аватара
  rating: Number,                   // Рейтинг игрока (ELO)
  rank: String,                     // Ранг: 'Rookie', 'Beginner', 'Intermediate', 'Advanced', 'Expert', 'Master', 'Grandmaster'
  
  stats: {
    gamesPlayed: Number,            // Количество сыгранных игр
    gamesWon: Number,               // Количество побед
    winRate: Number,                // Процент побед
    averageGameTime: Number,        // Среднее время игры (секунды)
    bestWinStreak: Number,          // Лучшая серия побед
    currentWinStreak: Number,       // Текущая серия побед
    totalShots: Number,             // Общее количество выстрелов
    totalHits: Number,              // Общее количество попаданий
    accuracy: Number,               // Точность стрельбы (%)
    totalShipsSunk: Number          // Общее количество потопленных кораблей
  },
  
  preferences: {
    theme: String,                  // 'classic', 'dark', 'ocean'
    soundEnabled: Boolean,          // Включены ли звуки
    notificationsEnabled: Boolean,  // Включены ли уведомления
    language: String,               // Язык интерфейса
    animationsEnabled: Boolean      // Включены ли анимации
  },
  
  friends: [ObjectId],              // Список ID друзей
  achievements: [String],           // Достижения
  isOnline: Boolean,                // Статус онлайн
  lastActive: Date,                 // Последняя активность
  currentRoom: ObjectId,            // Текущая комната
  createdAt: Date,                  // Дата регистрации
  updatedAt: Date                   // Дата обновления
}
```

**Индексы:**
- `email` (уникальный)
- `username` (уникальный)
- `rating` (по убыванию)
- `isOnline`
- `lastActive`

### 2.2 Rooms (Комнаты)

```javascript
{
  _id: ObjectId,                    // Уникальный идентификатор
  code: String,                     // Уникальный код комнаты (6 символов)
  name: String,                     // Название комнаты
  type: String,                     // 'public', 'private', 'tournament'
  host: ObjectId,                   // ID создателя комнаты
  
  players: [{
    user: ObjectId,                 // Ссылка на пользователя
    username: String,               // Имя игрока
    socketId: String,               // WebSocket ID
    field: [[Number]],              // Игровое поле 10x10
    ships: [ObjectId],              // Ссылки на корабли
    ready: Boolean,                 // Готовность к игре
    score: Number,                  // Счет в текущей игре
    joinedAt: Date                  // Время присоединения
  }],
  
  maxPlayers: Number,               // Максимальное количество игроков (2)
  currentPlayer: ObjectId,          // ID текущего игрока
  status: String,                   // 'waiting', 'playing', 'finished', 'cancelled'
  winner: ObjectId,                 // ID победителя
  
  gameSettings: {
    timeLimit: Number,              // Лимит времени на ход (секунды)
    allowSpectators: Boolean,       // Разрешить наблюдателей
    chatEnabled: Boolean,           // Включен ли чат
    gameMode: String                // 'classic', 'tournament'
  },
  
  gameStartTime: Date,              // Время начала игры
  gameEndTime: Date,                // Время окончания игры
  moves: [ObjectId],                // Ссылки на ходы
  chat: [ObjectId],                 // Ссылки на сообщения чата
  createdAt: Date,                  // Дата создания
  updatedAt: Date                   // Дата обновления
}
```

**Индексы:**
- `code` (уникальный)
- `host`
- `status`
- `type`
- `createdAt`

### 2.3 Ships (Корабли)

```javascript
{
  _id: ObjectId,                    // Уникальный идентификатор
  type: String,                     // 'battleship', 'cruiser', 'destroyer', 'submarine'
  size: Number,                     // Размер корабля (1-4)
  
  positions: [{
    x: Number,                      // Координата X (0-9)
    y: Number                       // Координата Y (0-9)
  }],
  
  hits: [Number],                   // Массив попаданий (0 - не попадали, 1 - попадали)
  sunk: Boolean,                    // Потоплен ли корабль
  sunkAt: Date,                     // Время потопления
  
  player: ObjectId,                 // ID игрока-владельца
  room: ObjectId,                   // ID комнаты
  game: ObjectId,                   // ID игры
  
  createdAt: Date,                  // Дата создания
  updatedAt: Date                   // Дата обновления
}
```

**Индексы:**
- `player`
- `room`
- `game`
- `type`

### 2.4 Moves (Ходы)

```javascript
{
  _id: ObjectId,                    // Уникальный идентификатор
  room: ObjectId,                   // ID комнаты
  game: ObjectId,                   // ID игры
  player: ObjectId,                 // ID игрока
  targetPlayer: ObjectId,           // ID цели
  
  position: {
    x: Number,                      // Координата X
    y: Number                       // Координата Y
  },
  
  result: String,                   // 'hit', 'miss', 'sunk'
  shipHit: ObjectId,                // ID корабля (если попал)
  turnNumber: Number,               // Номер хода в игре
  timeSpent: Number,                // Время на ход (секунды)
  
  timestamp: Date,                  // Время хода
  createdAt: Date                   // Дата создания записи
}
```

**Индексы:**
- `room`
- `game`
- `player`
- `timestamp`
- `turnNumber`

### 2.5 Messages (Сообщения чата)

```javascript
{
  _id: ObjectId,                    // Уникальный идентификатор
  room: ObjectId,                   // ID комнаты
  sender: ObjectId,                 // ID отправителя
  senderName: String,               // Имя отправителя
  message: String,                  // Текст сообщения
  type: String,                     // 'chat', 'system', 'private'
  recipient: ObjectId,              // ID получателя (для приватных сообщений)
  
  edited: Boolean,                  // Было ли отредактировано
  editedAt: Date,                   // Время редактирования
  deleted: Boolean,                 // Было ли удалено
  deletedAt: Date,                  // Время удаления
  
  timestamp: Date,                  // Время отправки
  createdAt: Date                   // Дата создания записи
}
```

**Индексы:**
- `room`
- `sender`
- `timestamp`
- `type`

### 2.6 Games (Игры)

```javascript
{
  _id: ObjectId,                    // Уникальный идентификатор
  room: ObjectId,                   // ID комнаты
  players: [ObjectId],              // ID игроков
  winner: ObjectId,                 // ID победителя
  duration: Number,                 // Длительность игры (секунды)
  
  moves: [ObjectId],                // Ссылки на ходы
  ships: [ObjectId],                // Ссылки на корабли
  
  finalStats: {
    player1: {
      userId: ObjectId,             // ID игрока
      shots: Number,                // Количество выстрелов
      hits: Number,                 // Количество попаданий
      accuracy: Number,             // Точность (%)
      shipsSunk: Number,            // Количество потопленных кораблей
      timeSpent: Number             // Время игры (секунды)
    },
    player2: {
      userId: ObjectId,
      shots: Number,
      hits: Number,
      accuracy: Number,
      shipsSunk: Number,
      timeSpent: Number
    }
  },
  
  gameMode: String,                 // 'classic', 'tournament'
  startTime: Date,                  // Время начала
  endTime: Date,                    // Время окончания
  createdAt: Date                   // Дата создания записи
}
```

**Индексы:**
- `room`
- `players`
- `winner`
- `startTime`
- `gameMode`

### 2.7 Achievements (Достижения)

```javascript
{
  _id: ObjectId,                    // Уникальный идентификатор
  name: String,                     // Название достижения
  description: String,              // Описание
  icon: String,                     // Иконка достижения
  category: String,                 // 'combat', 'social', 'special', 'milestone'
  
  requirements: {
    gamesWon: Number,               // Требуемое количество побед
    winStreak: Number,              // Требуемая серия побед
    accuracy: Number,               // Требуемая точность
    gamesPlayed: Number,            // Требуемое количество игр
    shipsSunk: Number,              // Требуемое количество потопленных кораблей
    timePlayed: Number,             // Требуемое время игры (часы)
    friendsCount: Number            // Требуемое количество друзей
  },
  
  reward: {
    points: Number,                 // Очки за достижение
    title: String,                  // Титул
    badge: String,                  // Значок
    experience: Number              // Опыт
  },
  
  rarity: String,                   // 'common', 'rare', 'epic', 'legendary'
  isActive: Boolean,                // Активно ли достижение
  isHidden: Boolean,                // Скрыто ли достижение
  createdAt: Date,                  // Дата создания
  updatedAt: Date                   // Дата обновления
}
```

**Индексы:**
- `category`
- `rarity`
- `isActive`

## 3. Связи между коллекциями

### 3.1 Основные связи
```
Users (1) ←→ (N) Rooms (как host)
Users (1) ←→ (N) Rooms (как player)
Rooms (1) ←→ (N) Ships
Rooms (1) ←→ (N) Moves
Rooms (1) ←→ (N) Messages
Rooms (1) ←→ (1) Games
Users (1) ←→ (N) Achievements (через промежуточную коллекцию)
```

### 3.2 Схема связей
```
┌─────────┐    ┌─────────┐    ┌─────────┐
│  Users  │◄──►│  Rooms  │◄──►│  Ships  │
└─────────┘    └─────────┘    └─────────┘
     │              │              │
     │              │              │
     ▼              ▼              ▼
┌─────────┐    ┌─────────┐    ┌─────────┐
│Achieve- │    │  Moves  │    │Messages │
│ments    │    └─────────┘    └─────────┘
└─────────┘         │              │
     │              │              │
     │              ▼              │
     │         ┌─────────┐         │
     └────────►│  Games  │◄────────┘
               └─────────┘
```

## 4. Оптимизация производительности

### 4.1 Индексы
- **Составные индексы** для часто используемых запросов
- **Частичные индексы** для фильтрации по статусу
- **Текстовые индексы** для поиска пользователей

### 4.2 Агрегация
- **Статистика игроков** - предварительно вычисленные значения
- **Рейтинги** - обновление через background jobs
- **Аналитика** - агрегированные данные для отчетов

### 4.3 Кэширование
- **Redis** для кэширования активных комнат
- **In-memory кэш** для часто запрашиваемых данных
- **CDN** для статических ресурсов

## 5. Миграции данных

### 5.1 Версионирование схемы
- **Версионирование коллекций** через поле `schemaVersion`
- **Миграционные скрипты** для обновления данных
- **Backup стратегия** перед миграциями

### 5.2 Примеры миграций
```javascript
// Добавление нового поля
db.users.updateMany(
  { preferences: { $exists: false } },
  { $set: { preferences: { theme: 'classic', soundEnabled: true } } }
);

// Индексация существующих данных
db.rooms.createIndex({ "players.user": 1, status: 1 });
```

## 6. Безопасность данных

### 6.1 Шифрование
- **Пароли** - bcrypt с salt
- **Персональные данные** - шифрование чувствительных полей
- **Транзитные данные** - HTTPS/TLS

### 6.2 Доступ к данным
- **Роли пользователей** - admin, moderator, user
- **Права доступа** - на уровне коллекций и полей
- **Аудит** - логирование всех операций с данными

### 6.3 Резервное копирование
- **Ежедневные бэкапы** - полное копирование
- **Инкрементальные бэкапы** - каждые 6 часов
- **Тестирование восстановления** - еженедельно

## 7. Мониторинг БД

### 7.1 Метрики производительности
- **Время выполнения запросов**
- **Использование индексов**
- **Размер коллекций**
- **Количество соединений**

### 7.2 Алерты
- **Медленные запросы** (> 100ms)
- **Высокое использование памяти** (> 80%)
- **Ошибки подключения**
- **Недоступность БД**
