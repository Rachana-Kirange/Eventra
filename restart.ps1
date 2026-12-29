# restart.ps1 – Cleanly kill port 8080 then start the Spring Boot app
Write-Host "Stopping any process on port 8080..." -ForegroundColor Yellow
Get-NetTCPConnection -LocalPort 8080 -ErrorAction SilentlyContinue |
    Select-Object -ExpandProperty OwningProcess -Unique |
    ForEach-Object { Stop-Process -Id $_ -Force -ErrorAction SilentlyContinue }
Start-Sleep -Seconds 2
Write-Host "Starting Eventra..." -ForegroundColor Green
./mvnw spring-boot:run
