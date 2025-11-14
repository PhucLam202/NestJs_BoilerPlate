# NestJS Boilerplate

A reusable NestJS boilerplate with authentication, database management, and API documentation.

## Features

- 🚀 **NestJS Framework** - Progressive Node.js framework for building efficient and scalable applications
- 🔐 **JWT Authentication** - Secure authentication with refresh tokens
- 🗄️ **Prisma ORM** - Modern database toolkit for PostgreSQL
- 📚 **Swagger Documentation** - Auto-generated API documentation
- ✅ **Input Validation** - Built-in validation with class-validator
- 🛠️ **Biome** - Fast and modern linter and formatter
- 🏗️ **Modular Architecture** - Clean and maintainable code structure

## Tech Stack

- **Framework**: NestJS
- **Database**: PostgreSQL with Prisma ORM
- **Authentication**: JWT with refresh tokens
- **Validation**: class-validator & class-transformer
- **Documentation**: Swagger/OpenAPI
- **Code Quality**: Biome for linting and formatting

## Project Structure

```
src/
├── modules/
│   ├── users/                 # User management module
│   │   ├── users.controller.ts
│   │   ├── users.service.ts
│   │   ├── users.module.ts
│   │   └── dto/
│   │       ├── create-user.dto.ts
│   │       ├── update-user.dto.ts
│   │       └── user-response.dto.ts
│   └── auth/                  # Authentication module
│       ├── auth.controller.ts
│       ├── auth.service.ts
│       ├── auth.module.ts
│       ├── dto/
│       ├── guards/
│       ├── strategies/
│       └── decorators/
├── config/                    # Configuration management
│   ├── configuration.ts
│   └── configuration.module.ts
├── common/                    # Shared utilities
│   └── database/
│       ├── database.module.ts
│       └── prisma.service.ts
├── app.module.ts              # Root module
└── main.ts                    # Application entry point

prisma/
├── schema.prisma              # Database schema
└── migrations/                # Database migrations
```

## Getting Started

### Prerequisites

- Node.js (v16+)
- PostgreSQL database
- npm or yarn

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd nestjs-boilerplate
   ```

2. **Install dependencies**
   ```bash
   # Using pnpm (recommended)
   pnpm install

   # Alternative using npm (if pnpm fails)
   npm install
   ```

3. **Environment setup**
   ```bash
   cp .env.example .env
   ```

   Update the `.env` file with your database credentials:
   ```env
   DATABASE_URL="postgresql://username:password@localhost:5432/your_db"
   JWT_SECRET="your-super-secret-jwt-key"
   ```

4. **Database setup**
   ```bash
   # Generate Prisma client
   pnpm run db:generate

   # Run database migrations
   pnpm run db:migrate

   # Optional: Seed database with test data
   pnpm run db:seed
   ```

5. **Start the application**
   ```bash
   # Development mode with hot reload
   pnpm run start:dev

   # Production mode
   pnpm run build
   pnpm run start:prod
   ```

> **Note**: This project uses pnpm for package management. See [PNPM_MIGRATION.md](./PNPM_MIGRATION.md) for detailed migration guide and troubleshooting.

## API Documentation

Once the application is running, you can access:

- **Swagger UI**: http://localhost:3000/api/docs
- **API JSON**: http://localhost:3000/api/docs-json

## Available Scripts

### Core Application
- `pnpm run build` - Build the application
- `pnpm run start` - Start the application
- `pnpm run start:dev` - Start in development mode with hot reload
- `pnpm run start:debug` - Start in debug mode
- `pnpm run start:prod` - Start in production mode

### Code Quality
- `pnpm run format` - Format code with Biome
- `pnpm run format:check` - Check formatting without modifying
- `pnpm run lint` - Run Biome linter
- `pnpm run lint:fix` - Fix linting issues automatically
- `pnpm run clean` - Remove node_modules and dist folders

### Testing
- `pnpm run test` - Run unit tests
- `pnpm run test:cov` - Run tests with coverage
- `pnpm run test:e2e` - Run end-to-end tests

### Database Management
- `pnpm run db:generate` - Generate Prisma client
- `pnpm run db:migrate` - Run database migrations
- `pnpm run db:studio` - Open Prisma Studio
- `pnpm run db:seed` - Seed database with test data
- `pnpm run db:reset` - Reset database (all data will be lost)

> **Package Manager**: All commands use pnpm. You can replace `pnpm` with `npm` if needed.

## API Endpoints

### Authentication

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/auth/register` | Register new user | No |
| POST | `/auth/login` | Login user | No |
| POST | `/auth/refresh` | Refresh access token | No |
| POST | `/auth/logout` | Logout user | Yes |
| POST | `/auth/logout-all` | Logout from all devices | Yes |

### Users

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/users` | Get all users | Admin |
| GET | `/users/profile` | Get current user profile | Yes |
| GET | `/users/:id` | Get user by ID | Admin |
| POST | `/users` | Create new user | Admin |
| PATCH | `/users/profile` | Update current profile | Yes |
| PATCH | `/users/:id` | Update user by ID | Admin |
| DELETE | `/users/:id` | Soft delete user | Admin |

## Usage Examples

### Register a new user

```bash
curl -X POST http://localhost:3000/auth/register \\
  -H "Content-Type: application/json" \\
  -d '{
    "email": "user@example.com",
    "password": "password123",
    "firstName": "John",
    "lastName": "Doe"
  }'
```

### Login

```bash
curl -X POST http://localhost:3000/auth/login \\
  -H "Content-Type: application/json" \\
  -d '{
    "email": "user@example.com",
    "password": "password123"
  }'
```

### Access protected endpoint

```bash
curl -X GET http://localhost:3000/users/profile \\
  -H "Authorization: Bearer <your-jwt-token>"
```

## Database Schema

The application uses the following main entities:

- **User**: Basic user information with authentication
- **RefreshToken**: JWT refresh token management

You can view the full schema in `prisma/schema.prisma`.

## Development

### Code Quality

The project uses Biome for code formatting and linting:

```bash
# Format code
npm run format

# Run linter
npm run lint
```

### Database Management

```bash
# Create a new migration
npx prisma migrate dev --name migration_name

# Reset database
npx prisma migrate reset

# View database in Prisma Studio
npm run db:studio
```

### Adding New Modules

1. Create module folder in `src/modules/`
2. Create controller, service, and module files
3. Add DTOs for request/response
4. Import module in `app.module.ts`

### Environment Variables

- `NODE_ENV`: Application environment (development/production/test)
- `PORT`: Server port (default: 3000)
- `CORS_ORIGIN`: CORS allowed origins
- `DATABASE_URL`: PostgreSQL connection string
- `JWT_SECRET`: Secret key for JWT signing
- `JWT_EXPIRES_IN`: JWT token expiration time

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and linting
5. Submit a pull request

## License

This project is licensed under the MIT License.