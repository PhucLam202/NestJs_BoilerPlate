#!/bin/bash

# NestJS Boilerplate Setup Script
# This script helps set up the project after pnpm migration

set -e

echo "🚀 NestJS Boilerplate Setup Script"
echo "=================================="

# Check if pnpm is installed
if ! command -v pnpm &> /dev/null; then
    echo "❌ pnpm is not installed. Installing pnpm..."
    npm install -g pnpm
else
    echo "✅ pnpm is already installed"
fi

# Show pnpm version
echo "📦 pnpm version: $(pnpm --version)"

# Clean any existing npm artifacts
echo "🧹 Cleaning npm artifacts..."
rm -rf node_modules package-lock.json 2>/dev/null || true

# Install dependencies with retry logic
echo "📦 Installing dependencies..."
max_attempts=3
attempt=1

while [ $attempt -le $max_attempts ]; do
    echo "Attempt $attempt of $max_attempts..."

    if pnpm install --registry https://registry.npmjs.org/ --prefer-offline; then
        echo "✅ Dependencies installed successfully!"
        break
    else
        echo "❌ Installation failed on attempt $attempt"

        if [ $attempt -eq $max_attempts ]; then
            echo "🔄 All attempts failed. Trying alternative approach..."

            # Try with npm as fallback
            echo "🔄 Falling back to npm..."
            npm install --no-package-lock

            if [ $? -eq 0 ]; then
                echo "✅ npm installation successful. You can switch back to pnpm later."
                echo "💡 Consider running: npm install -g pnpm && pnpm import"
                break
            else
                echo "❌ Even npm installation failed."
                echo "💡 Please check your network connection and try again manually."
                exit 1
            fi
        fi

        # Clean up and retry
        rm -rf node_modules 2>/dev/null || true
        sleep 5
        ((attempt++))
    fi
done

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "❌ Installation failed - node_modules not created"
    exit 1
fi

# Generate Prisma client
echo "🗄️ Generating Prisma client..."
if pnpm run db:generate; then
    echo "✅ Prisma client generated successfully!"
else
    echo "❌ Prisma client generation failed"
    echo "💡 You may need to run 'pnpm run db:generate' manually after setup"
fi

# Check if TypeScript builds successfully
echo "🔍 Checking TypeScript compilation..."
if pnpm run build; then
    echo "✅ TypeScript compilation successful!"
else
    echo "⚠️ TypeScript compilation failed. Check for any missing dependencies or configuration issues."
fi

# Create environment file if it doesn't exist
if [ ! -f ".env" ]; then
    echo "📝 Creating environment file..."
    cp .env.example .env
    echo "✅ .env file created from .env.example"
    echo "💡 Please update the .env file with your database credentials"
fi

echo ""
echo "🎉 Setup completed!"
echo ""
echo "Next steps:"
echo "1. Update .env file with your database credentials"
echo "2. Run database migrations: pnpm run db:migrate"
echo "3. Start development server: pnpm run start:dev"
echo "4. Visit http://localhost:3000/api/docs for API documentation"
echo ""
echo "For troubleshooting, see PNPM_MIGRATION.md"