# Quiz App

An interactive quiz application built with **Next.js 16**, **React 19**, and **TypeScript**.
Pick a topic, answer multiple-choice questions, and get scored. The UI supports
multiple languages via a built-in i18n layer.

---

## Prerequisites

You need **Node.js** installed (the project is developed against Node 24, and
Next.js 16 requires Node **18.18 or newer**).

### 1. Check whether Node.js is already installed

```bash
node -v
```

If you see a version like `v24.11.0` (or anything `v18.18+`), you're good.
If the command is *not found*, install Node.js first.

### 2. Install Node.js (if needed)

- **macOS (Homebrew):**
  ```bash
  brew install node
  ```
- **Any OS — official installer:** download the LTS build from
  <https://nodejs.org> and run it.
- **Recommended for managing versions — nvm:**
  ```bash
  # install nvm, then:
  nvm install 24
  nvm use 24
  ```

### 3. Verify Node.js and npm

```bash
node -v   # e.g. v24.11.0
npm -v    # e.g. 10.x.x
```

`npm` ships together with Node.js, so once `node -v` works `npm -v` should too.

---

## Getting started

### 1. Install dependencies

From the project root:

```bash
npm install
```

This reads `package.json` / `package-lock.json` and installs everything into
`node_modules/`.

### 2. Run the app in development mode

```bash
npm run dev
```

Then open <http://localhost:3000> in your browser. The dev server hot-reloads on
file changes.

### 3. Build and run for production

```bash
npm run build   # creates an optimized production build in .next/
npm run start   # serves the production build (default: http://localhost:3000)
```

---

## Available scripts

| Command                 | What it does                                              |
| ----------------------- | -------------------------------------------------------- |
| `npm run dev`           | Start the development server (hot reload) on port 3000   |
| `npm run build`         | Create a production build                                 |
| `npm run start`         | Serve the production build                                |
| `npm run lint`          | Run ESLint                                                |
| `npm run typecheck`     | Type-check the project with `tsc --noEmit`               |
| `npm run test`          | Run the test suite once (Vitest)                          |
| `npm run test:coverage` | Run tests with a coverage report                          |

---

## Project structure

```
.
├── public/                  # Static assets served as-is (icons, svgs)
├── src/
│   ├── app/                 # Next.js App Router (routes & layouts)
│   │   ├── layout.tsx       # Root layout (wraps every page)
│   │   ├── page.tsx         # Home page — topic selection
│   │   ├── globals.css      # Global styles (Tailwind)
│   │   ├── api/
│   │   │   └── health/      # GET /api/health → { status: "ok" }
│   │   └── quiz/
│   │       └── [topicId]/   # Dynamic quiz page per topic
│   │           └── page.tsx
│   ├── components/          # Reusable React components
│   │   ├── Navbar.tsx
│   │   ├── TopicCard.tsx    # Topic tile on the home page
│   │   └── QuizRunner.tsx   # Drives a quiz: questions, answers, scoring
│   ├── data/
│   │   └── quizzes.ts       # All topics & questions (static content)
│   ├── i18n/                # Internationalization
│   │   ├── LanguageContext.tsx  # React context for current language
│   │   └── translations.ts      # UI string translations
│   └── types/
│       └── quiz.ts          # Shared TypeScript types (Topic, Question, …)
├── __tests__/               # Vitest + Testing Library test files
├── next.config.ts           # Next.js configuration (standalone output)
├── tsconfig.json            # TypeScript configuration
├── vitest.config.ts         # Vitest (test runner) configuration
├── eslint.config.mjs        # ESLint configuration
├── postcss.config.mjs       # PostCSS / Tailwind setup
└── package.json             # Scripts & dependencies
```

### How it fits together

1. **`src/data/quizzes.ts`** holds the quiz content (topics + questions), typed
   by **`src/types/quiz.ts`**.
2. The **home page** (`src/app/page.tsx`) renders a **`TopicCard`** for each topic.
3. Selecting a topic navigates to **`/quiz/[topicId]`**, which renders
   **`QuizRunner`** to step through questions and compute the score.
4. **`src/i18n/`** provides language switching for all UI text.

---

## Tech stack

- **Next.js 16** (App Router) + **React 19**
- **TypeScript 5**
- **Tailwind CSS 4**
- **Vitest** + **Testing Library** for tests
- **lucide-react** for icons
