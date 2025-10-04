# Todo List Laravel API - Setup Script (Windows PowerShell)

Write-Host "🚀 Starting Todo List Laravel API Setup..." -ForegroundColor Green

# Check if Docker is running
try {
    docker info | Out-Null
} catch {
    Write-Host "❌ Docker is not running. Please start Docker first." -ForegroundColor Red
    exit 1
}

Write-Host "📦 Building and starting Docker containers..." -ForegroundColor Yellow
docker-compose up -d --build

Write-Host "⏳ Waiting for containers to be ready..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

Write-Host "📚 Installing Composer dependencies..." -ForegroundColor Yellow
docker-compose exec -T app composer install --no-dev --optimize-autoloader

Write-Host "🔑 Generating application key..." -ForegroundColor Yellow
docker-compose exec -T app php artisan key:generate

Write-Host "🗄️ Running database migrations..." -ForegroundColor Yellow
docker-compose exec -T app php artisan migrate --force

Write-Host "🌱 Publishing Sanctum configuration..." -ForegroundColor Yellow
docker-compose exec -T app php artisan vendor:publish --provider="Laravel\Sanctum\SanctumServiceProvider" --force

Write-Host "🧹 Clearing application cache..." -ForegroundColor Yellow
docker-compose exec -T app php artisan config:cache
docker-compose exec -T app php artisan route:cache
docker-compose exec -T app php artisan view:cache

Write-Host "✅ Setup completed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 Application is running at: http://localhost:8080" -ForegroundColor Cyan
Write-Host "📧 MailHog interface: http://localhost:8025" -ForegroundColor Cyan
Write-Host "📊 API Base URL: http://localhost:8080/api" -ForegroundColor Cyan
Write-Host ""
Write-Host "📖 Check API_DOCUMENTATION.md for usage examples" -ForegroundColor White
Write-Host ""
Write-Host "🔧 Useful commands:" -ForegroundColor White
Write-Host "  - View logs: docker-compose logs -f app" -ForegroundColor Gray
Write-Host "  - Enter container: docker-compose exec app bash" -ForegroundColor Gray
Write-Host "  - Stop containers: docker-compose down" -ForegroundColor Gray
