# Todo List Laravel API

Aplikasi Todo List berbasis Laravel 12 dengan Docker dan REST API menggunakan autentikasi token (Laravel Sanctum).

## Fitur

- ✅ Full REST API
- ✅ Autentikasi menggunakan token (Laravel Sanctum)
- ✅ Docker containerization
- ✅ CRUD Operations untuk Todo
- ✅ User management
- ✅ API Resources untuk response formatting
- ✅ Validasi request
- ✅ Pagination
- ✅ Database relationships

## Teknologi yang Digunakan

- **Laravel 12** - PHP Framework
- **MySQL 8.0** - Database
- **Redis** - Caching dan sessions
- **Nginx** - Web server
- **Docker & Docker Compose** - Containerization
- **Laravel Sanctum** - API Authentication
- **MailHog** - Email testing

## Persyaratan Sistem

- Docker & Docker Compose
- Git

## Instalasi dan Setup

### 1. Clone Repository

```bash
git clone <repository-url>
cd Todo-list_Laravel12
```

### 2. Setup Environment

```bash
# Copy file environment
cp .env.example .env

# Update konfigurasi database di .env
DB_CONNECTION=mysql
DB_HOST=db
DB_PORT=3306
DB_DATABASE=todolist_laravel12
DB_USERNAME=laravel
DB_PASSWORD=secret

REDIS_HOST=redis
MAIL_HOST=mailhog
MAIL_PORT=1025
```

### 3. Menjalankan dengan Docker

```bash
# Build dan jalankan containers
docker-compose up -d --build

# Install dependencies
docker-compose exec app composer install

# Generate application key
docker-compose exec app php artisan key:generate

# Jalankan migrasi database
docker-compose exec app php artisan migrate

# (Opsional) Jalankan seeder
docker-compose exec app php artisan db:seed
```

### 4. Akses Aplikasi

- **API Base URL**: http://localhost:8080/api
- **MailHog Interface**: http://localhost:8025
- **MySQL**: localhost:3306

## API Documentation

### Authentication Endpoints

#### Register User
```http
POST /api/register
Content-Type: application/json

{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123",
    "password_confirmation": "password123"
}
```

**Response:**
```json
{
    "success": true,
    "message": "User registered successfully",
    "data": {
        "user": {
            "id": 1,
            "name": "John Doe",
            "email": "john@example.com",
            "created_at": "2024-01-01 10:00:00",
            "updated_at": "2024-01-01 10:00:00"
        },
        "token": "1|abc123...",
        "token_type": "Bearer"
    }
}
```

#### Login User
```http
POST /api/login
Content-Type: application/json

{
    "email": "john@example.com",
    "password": "password123"
}
```

#### Get User Profile
```http
GET /api/profile
Authorization: Bearer {token}
```

#### Logout
```http
POST /api/logout
Authorization: Bearer {token}
```

### Todo Endpoints

**Note: Semua endpoint todo memerlukan autentikasi Bearer token**

#### Get All Todos
```http
GET /api/todos
Authorization: Bearer {token}
```

#### Create Todo
```http
POST /api/todos
Authorization: Bearer {token}
Content-Type: application/json

{
    "title": "Belajar Laravel",
    "description": "Mempelajari Laravel dan Docker",
    "due_date": "2024-12-31 23:59:59"
}
```

#### Get Single Todo
```http
GET /api/todos/{id}
Authorization: Bearer {token}
```

#### Update Todo
```http
PUT /api/todos/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
    "title": "Belajar Laravel Updated",
    "description": "Mempelajari Laravel, Docker, dan API",
    "completed": true,
    "due_date": "2024-12-31 23:59:59"
}
```

#### Delete Todo
```http
DELETE /api/todos/{id}
Authorization: Bearer {token}
```

#### Mark Todo as Completed
```http
PATCH /api/todos/{id}/complete
Authorization: Bearer {token}
```

#### Mark Todo as Incomplete
```http
PATCH /api/todos/{id}/incomplete
Authorization: Bearer {token}
```

## Docker Services

### Application Container (app)
- **Image**: Custom PHP 8.2-FPM
- **Port**: 9000 (internal)
- **Volume**: Project files mounted to `/var/www`

### Web Server (webserver)
- **Image**: nginx:alpine
- **Port**: 8080 → 80
- **Configuration**: `/docker/nginx/default.conf`

### Database (db)
- **Image**: mysql:8.0
- **Port**: 3306
- **Database**: `todolist_laravel12`
- **Username**: `laravel`
- **Password**: `secret`

### Redis Cache (redis)
- **Image**: redis:7-alpine
- **Port**: 6379

### Mail Testing (mailhog)
- **Image**: mailhog/mailhog
- **SMTP Port**: 1025
- **Web Interface**: 8025

## Perintah Docker Useful

```bash
# Melihat status containers
docker-compose ps

# Melihat logs
docker-compose logs -f app

# Masuk ke container app
docker-compose exec app bash

# Restart services
docker-compose restart

# Stop dan remove containers
docker-compose down

# Rebuild containers
docker-compose up -d --build
```

## Testing API

### Menggunakan cURL

```bash
# Register
curl -X POST http://localhost:8080/api/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "password": "password123",
    "password_confirmation": "password123"
  }'

# Login
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'

# Create Todo (gunakan token dari response login)
curl -X POST http://localhost:8080/api/todos \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "title": "Test Todo",
    "description": "This is a test todo"
  }'
```

## Troubleshooting

### Problem: Permission denied saat menjalankan Docker
**Solution**: Pastikan user memiliki permission untuk Docker atau jalankan dengan `sudo`

### Problem: Port 8080 sudah digunakan
**Solution**: Ubah port di `docker-compose.yml` pada service webserver

### Problem: Database connection refused
**Solution**: Pastikan container database sudah running dan tunggu beberapa detik setelah start

### Problem: 500 Internal Server Error
**Solution**: 
1. Cek logs: `docker-compose logs -f app`
2. Pastikan `.env` sudah dikonfigurasi dengan benar
3. Jalankan `docker-compose exec app php artisan config:cache`

## Pengembangan

### Menambahkan Package Baru
```bash
docker-compose exec app composer require package/name
```

### Menjalankan Migrasi
```bash
docker-compose exec app php artisan migrate
```

### Membuat Model/Controller Baru
```bash
docker-compose exec app php artisan make:model ModelName -m
docker-compose exec app php artisan make:controller ControllerName
```

### Menjalankan Artisan Command
```bash
docker-compose exec app php artisan command:name
```

## Keamanan

- Semua endpoint API (kecuali register dan login) memerlukan autentikasi Bearer token
- Password di-hash menggunakan bcrypt
- Validasi input pada setiap endpoint
- User hanya dapat mengakses todo miliknya sendiri
- Token dapat di-revoke dengan endpoint logout

## License

This project is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
