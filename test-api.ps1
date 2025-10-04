# Test API dengan PowerShell

# Test 1: Register User
Write-Host "Testing User Registration..." -ForegroundColor Yellow

$registerData = @{
    name = "Test User"
    email = "test@example.com"
    password = "password123"
    password_confirmation = "password123"
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "http://localhost:8080/api/register" -Method POST -Body $registerData -ContentType "application/json"

Write-Host "Registration Response:" -ForegroundColor Green
$response | ConvertTo-Json -Depth 3

# Simpan token untuk test selanjutnya
$token = $response.data.token

# Test 2: Login User
Write-Host "`nTesting User Login..." -ForegroundColor Yellow

$loginData = @{
    email = "test@example.com"
    password = "password123"
} | ConvertTo-Json

$loginResponse = Invoke-RestMethod -Uri "http://localhost:8080/api/login" -Method POST -Body $loginData -ContentType "application/json"

Write-Host "Login Response:" -ForegroundColor Green
$loginResponse | ConvertTo-Json -Depth 3

# Test 3: Create Todo
Write-Host "`nTesting Create Todo..." -ForegroundColor Yellow

$headers = @{
    "Authorization" = "Bearer $token"
    "Content-Type" = "application/json"
}

$todoData = @{
    title = "Belajar Laravel API"
    description = "Mempelajari cara membuat REST API dengan Laravel dan Docker"
    due_date = "2024-12-31 23:59:59"
} | ConvertTo-Json

$todoResponse = Invoke-RestMethod -Uri "http://localhost:8080/api/todos" -Method POST -Body $todoData -Headers $headers

Write-Host "Create Todo Response:" -ForegroundColor Green
$todoResponse | ConvertTo-Json -Depth 3

# Test 4: Get All Todos
Write-Host "`nTesting Get All Todos..." -ForegroundColor Yellow

$getTodosResponse = Invoke-RestMethod -Uri "http://localhost:8080/api/todos" -Method GET -Headers $headers

Write-Host "Get Todos Response:" -ForegroundColor Green
$getTodosResponse | ConvertTo-Json -Depth 3

Write-Host "`nAPI Testing Completed Successfully!" -ForegroundColor Green
Write-Host "Application is running at: http://localhost:8080" -ForegroundColor Cyan
Write-Host "MailHog interface: http://localhost:8025" -ForegroundColor Cyan
