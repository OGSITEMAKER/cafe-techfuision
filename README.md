# Cafe TechFuision

A modern, responsive coffee shop website built with **Vite**, **React 18**, **TypeScript**, and **Tailwind CSS**. Features a rich UI powered by **shadcn/ui** components.

---

## Requirements

Before running this project, ensure you have one of the following installed:

| Package Manager | Minimum Version | Download Link |
|-----------------|-----------------|---------------|
| **Bun** (recommended) | 1.0+ | [https://bun.sh](https://bun.sh) |
| **Node.js + npm** | 18.x+ | [https://nodejs.org](https://nodejs.org) |

> Bun is recommended for faster installs and better performance, but npm works perfectly fine.

---

## Installation

### Quick Install (Automated)

**Windows:**
```bash
install.bat
```

**macOS / Linux:**
```bash
chmod +x install.sh
./install.sh
```

### Manual Install

**Using Bun:**
```bash
bun install
```

**Using npm:**
```bash
npm install
```

---

## Running the Project

### Development Server
```bash
# Using Bun
bun run dev

# Using npm
npm run dev
```
Opens the app at `http://localhost:5173`.

### Build for Production
```bash
bun run build
# or
npm run build
```

### Preview Production Build
```bash
bun run preview
# or
npm run preview
```

### Run Tests
```bash
bun test
# or
npm run test
```

### Run Linter
```bash
bun run lint
# or
npm run lint
```

---

## Tech Stack

| Technology | Purpose |
|------------|---------|
| [Vite](https://vitejs.dev) | Next-generation frontend build tool |
| [React 18](https://react.dev) | UI library |
| [TypeScript](https://www.typescriptlang.org) | Static type checking |
| [Tailwind CSS](https://tailwindcss.com) | Utility-first CSS framework |
| [shadcn/ui](https://ui.shadcn.com) | Accessible UI components |
| [Radix UI](https://www.radix-ui.com) | Headless UI primitives |
| [React Router](https://reactrouter.com) | Client-side routing |
| [Vitest](https://vitest.dev) | Unit testing framework |
| [ESLint](https://eslint.org) | Code linting |

---

## Project Structure

```
.
├── public/             # Static assets
├── src/
│   ├── assets/         # Images & media
│   ├── components/     # React components
│   │   └── ui/         # shadcn/ui components
│   ├── hooks/          # Custom React hooks
│   ├── lib/            # Utility functions
│   ├── pages/          # Page components
│   └── test/           # Test files
├── index.html          # Entry HTML file
├── package.json        # Dependencies & scripts
├── tailwind.config.ts  # Tailwind configuration
├── tsconfig.json       # TypeScript configuration
├── vite.config.ts      # Vite configuration
└── vitest.config.ts    # Vitest configuration
```

---

## Available Scripts

| Script | Description |
|--------|-------------|
| `dev` | Start development server |
| `build` | Build for production |
| `build:dev` | Build for development |
| `preview` | Preview production build |
| `lint` | Run ESLint |
| `test` | Run tests once |
| `test:watch` | Run tests in watch mode |

