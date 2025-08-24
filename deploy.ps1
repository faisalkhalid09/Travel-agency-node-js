# WanderlustTravel Deployment Script for Railway (PowerShell)
Write-Host "🚀 Deploying WanderlustTravel to Railway..." -ForegroundColor Green

# Check if Railway CLI is installed
try {
    railway --version | Out-Null
} catch {
    Write-Host "❌ Railway CLI is not installed. Installing now..." -ForegroundColor Red
    npm install -g @railway/cli
}

# Check if user is logged in
try {
    railway whoami | Out-Null
} catch {
    Write-Host "🔐 Please login to Railway:" -ForegroundColor Yellow
    railway login
}

# Build and test locally first
Write-Host "🔨 Building project locally to check for errors..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Build failed! Please fix the errors before deploying." -ForegroundColor Red
    exit 1
}

Write-Host "✅ Local build successful!" -ForegroundColor Green

# Deploy to Railway
Write-Host "🚂 Deploying to Railway..." -ForegroundColor Blue
railway up

if ($LASTEXITCODE -eq 0) {
    Write-Host "🎉 Deployment successful!" -ForegroundColor Green
    Write-Host "🌐 Opening deployed site..." -ForegroundColor Green
    railway open
} else {
    Write-Host "❌ Deployment failed! Check the logs:" -ForegroundColor Red
    railway logs
}
