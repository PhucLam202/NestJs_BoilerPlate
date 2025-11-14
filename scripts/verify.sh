#!/bin/bash

# NestJS Boilerplate Verification Script
# This script verifies that the pnpm migration was successful

set -e

echo "🔍 NestJS Boilerplate Verification Script"
echo "======================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print success
print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

# Function to print warning
print_warning() {
    echo -e "${YELLOW}⚠️ $1${NC}"
}

# Function to print error
print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    print_error "package.json not found. Are you in the project root?"
    exit 1
fi

print_success "Project directory validated"

# Check package.json for pnpm configuration
if grep -q "packageManager.*pnpm" package.json; then
    print_success "package.json includes pnpm packageManager specification"
else
    print_error "package.json missing pnpm packageManager specification"
fi

# Check for .npmrc
if [ -f ".npmrc" ]; then
    print_success ".npmrc configuration file exists"
else
    print_warning ".npmrc configuration file missing"
fi

# Check if pnpm is installed
if command -v pnpm &> /dev/null; then
    print_success "pnpm is installed ($(pnpm --version))"
else
    print_error "pnpm is not installed"
fi

# Check if node_modules exists
if [ -d "node_modules" ]; then
    print_success "node_modules directory exists"

    # Check for some key packages
    key_packages=("@nestjs/common" "@prisma/client" "typescript")
    for package in "${key_packages[@]}"; do
        if [ -d "node_modules/$package" ]; then
            print_success "$package is installed"
        else
            print_error "$package is missing"
        fi
    done
else
    print_error "node_modules directory does not exist"
    echo "💡 Run 'pnpm install' to install dependencies"
fi

# Check TypeScript configuration
if [ -f "tsconfig.json" ]; then
    print_success "TypeScript configuration exists"
else
    print_error "TypeScript configuration missing"
fi

# Check Prisma schema
if [ -f "prisma/schema.prisma" ]; then
    print_success "Prisma schema exists"
else
    print_error "Prisma schema missing"
fi

# Check environment file
if [ -f ".env" ]; then
    print_success ".env file exists"
else
    print_warning ".env file missing (copy from .env.example)"
fi

# Try to build if dependencies are installed
if [ -d "node_modules" ]; then
    echo ""
    echo "🏗️ Testing build process..."

    if pnpm run build 2>/dev/null; then
        print_success "TypeScript compilation successful"

        # Check if dist folder was created
        if [ -d "dist" ]; then
            print_success "Build output (dist) created successfully"
        else
            print_error "Build output (dist) not found"
        fi
    else
        print_error "TypeScript compilation failed"
    fi
fi

# Test Prisma client generation
if [ -d "node_modules" ] && command -v pnpm &> /dev/null; then
    echo ""
    echo "🗄️ Testing Prisma client generation..."

    if pnpm run db:generate 2>/dev/null; then
        print_success "Prisma client generated successfully"
    else
        print_error "Prisma client generation failed"
    fi
fi

echo ""
echo "📊 Verification Summary"
echo "======================"
echo ""
echo "📚 Documentation:"
echo "  - README.md: Updated with pnpm commands"
echo "  - DEVELOPMENT.md: Updated with pnpm commands"
echo "  - PNPM_MIGRATION.md: Detailed migration guide"
echo ""
echo "🛠️ Setup Scripts:"
echo "  - scripts/setup.sh: Automated setup script"
echo "  - scripts/verify.sh: This verification script"
echo ""
echo "🚀 Quick Start Commands:"
echo "  1. Install dependencies: pnpm install"
echo "  2. Setup environment: cp .env.example .env"
echo "  3. Setup database: pnpm run db:migrate"
echo "  4. Start development: pnpm run start:dev"
echo ""
echo "For help with network issues, see PNPM_MIGRATION.md"