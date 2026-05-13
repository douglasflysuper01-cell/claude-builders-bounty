# CLAUDE.md - Next.js 15 + SQLite SaaS Project

## Stack & Versions

- **Runtime**: Node.js 20+
- **Framework**: Next.js 15 (App Router)
- **Database**: SQLite via better-sqlite3 or @libsql/client (Turso)
- **Styling**: Tailwind CSS v4
- **Auth**: NextAuth.js v5 or Kinde
- **Deployment**: Vercel (serverless) or Fly.io (edge)

## Folder Structure

```
├── app/                    # Next.js App Router pages
│   ├── (auth)/             # Auth routes (login, register)
│   ├── (dashboard)/        # Protected dashboard routes
│   ├── api/                # API Route Handlers
│   └── layout.tsx          # Root layout
├── components/             # React components
│   ├── ui/                 # Base UI components (buttons, inputs)
│   └── features/           # Feature-specific components
├── lib/                    # Core utilities
│   ├── db.ts              # Database client singleton
│   ├── auth.ts            # Auth configuration
│   └── utils.ts           # Helper functions
├── db/                    # Database layer
│   ├── migrations/        # SQL migration files
│   └── schema.ts          # Drizzle/Prisma schema (optional)
├── scripts/               # CLI scripts (migrations, seeds)
└── public/               # Static assets
```

## Database Conventions

### Migrations

- Use migration files in `db/migrations/` with sequential naming
- Format: `YYYYMMDDHHMMSS_description.sql`
- Always include both UP and DOWN migrations
- Run migrations via: `npm run db:migrate`
- Never modify existing migration files after they're applied

### SQL Style

```sql
-- ✅ DO: Use snake_case for column names
CREATE TABLE users (
  id TEXT PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  created_at TEXT DEFAULT (datetime('now')),
  updated_at TEXT DEFAULT (datetime('now'))
);

-- ❌ DON'T: Use camelCase or weird prefixes
CREATE TABLE tbl_users (
  user_id INTEGER PRIMARY KEY,
  userEmail TEXT
);
```

### Data Types

- Use `TEXT` for all identifiers (UUIDs) and dates
- Use `INTEGER` for booleans (0/1) and counts
- Use `REAL` for currency/precise numbers
- Avoid `BLOB` unless strictly necessary

## Component Patterns

### File Naming

- Components: `PascalCase.tsx`
- Utilities/hooks: `camelCase.ts`
- Route handlers: `route.ts`

### Component Structure

```tsx
// ✅ DO: Colocate small components with their feature
// ❌ DON'T: Put everything in /components without organization

// components/features/auth/login-form.tsx
// components/features/dashboard/stats-card.tsx

// components/ui/button.tsx (shared UI)
```

### Server vs Client Components

- Default to Server Components
- Add `'use client'` only when needed for interactivity
- Keep client boundaries small

## Dev Commands

```bash
npm run dev          # Start development server
npm run build        # Production build
npm run db:migrate   # Run pending migrations
npm run db:seed      # Seed database with test data
npm run db:studio    # Open database browser (Drizzle)
```

## Patterns to Follow

1. **Route Groups**: Use `(auth)` and `(dashboard)` for route organization without affecting URLs
2. **Server Actions**: Prefer server actions for form mutations over API routes
3. **Singleton DB**: Use a singleton pattern for database connections to avoid connection issues
4. **Type Safety**: Generate types from database schema for end-to-end type safety

## Anti-Patterns to Avoid

1. **Don't** fetch data in client components that could be done server-side
2. **Don't** put business logic in route handlers—use service modules in `/lib`
3. **Don't** use `any` type—use proper type assertions or `unknown` with guards
4. **Don't** commit directly to `main`—use feature branches and PRs
5. **Don't** store sensitive data in SQLite—use environment variables

## What We Don't Do (And Why)

### No ORMs for Simple Projects

We prefer raw SQL or lightweight query builders. ORMs add complexity without value for small to medium SaaS apps. Use Drizzle only if schema management is needed.

### No Client-Side Auth State Management

Auth state is server-side only. Client components read from session, not local state.

### No Mixed Casings

SQLite convention is `snake_case`. Stick to it consistently.

### No Feature Flags Without Need

Keep it simple. If a feature isn't ready, don't merge it.
