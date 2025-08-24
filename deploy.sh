#!/bin/bash

# WanderlustTravel Deployment Script for Railway
echo "🚀 Deploying WanderlustTravel to Railway..."

# Check if Railway CLI is installed
if ! command -v railway &> /dev/null; then
    echo "❌ Railway CLI is not installed. Installing now..."
    npm install -g @railway/cli
fi

# Check if user is logged in
if ! railway whoami &> /dev/null; then
    echo "🔐 Please login to Railway:"
    railway login
fi

# Build and test locally first
echo "🔨 Building project locally to check for errors..."
npm run build

if [ $? -ne 0 ]; then
    echo "❌ Build failed! Please fix the errors before deploying."
    exit 1
fi

echo "✅ Local build successful!"

# Deploy to Railway
echo "🚂 Deploying to Railway..."
railway up

if [ $? -eq 0 ]; then
    echo "🎉 Deployment successful!"
    echo "🌐 Opening deployed site..."
    railway open
else
    echo "❌ Deployment failed! Check the logs:"
    railway logs
fi
