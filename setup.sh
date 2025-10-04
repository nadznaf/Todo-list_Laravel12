#!/bin/bash

# Todo List Laravel API - Setup Script

echo "🚀 Starting Todo List Laravel API Setup..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker first."
    exit 1
fi

echo "📦 Building and starting Docker containers..."
docker-compose up -d --build

echo "⏳ Waiting for containers to be ready..."
sleep 30

echo "📚 Installing Composer dependencies..."
docker-compose exec -T app composer install --no-dev --optimize-autoloader

echo "🔑 Generating application key..."
docker-compose exec -T app php artisan key:generate

echo "🗄️ Running database migrations..."
docker-compose exec -T app php artisan migrate --force

echo "🌱 Publishing Sanctum configuration..."
docker-compose exec -T app php artisan vendor:publish --provider="Laravel\Sanctum\SanctumServiceProvider" --force

echo "🧹 Clearing application cache..."
docker-compose exec -T app php artisan config:cache
docker-compose exec -T app php artisan route:cache
docker-compose exec -T app php artisan view:cache

echo "✅ Setup completed successfully!"
echo ""
echo "🌐 Application is running at: http://localhost:8080"
echo "📧 MailHog interface: http://localhost:8025"
echo "📊 API Base URL: http://localhost:8080/api"
echo ""
echo "📖 Check API_DOCUMENTATION.md for usage examples"
echo ""
echo "🔧 Useful commands:"
echo "  - View logs: docker-compose logs -f app"
echo "  - Enter container: docker-compose exec app bash"
echo "  - Stop containers: docker-compose down"
