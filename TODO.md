# GitHub Pages Deployment Fix — Plan

## Information Gathered
- Project: Vite + React 18 + TypeScript + Tailwind CSS + shadcn/ui
- Uses BrowserRouter from react-router-dom
- `gh-pages` already in devDependencies
- Repo name: `cafe-techfusion`
- Username placeholder: `YOUR_USERNAME`

## Files Edited

- [x] **vite.config.ts** — Added `base: "/cafe-techfusion/"`
- [x] **src/App.tsx** — Added `basename="/cafe-techfusion"` to `<BrowserRouter>`
- [x] **src/pages/NotFound.tsx** — Replaced `<a href="/">` with `<Link to="/">`
- [x] **package.json** — Added `homepage`, `predeploy`, and `deploy` scripts
- [x] **index.html** — Added SPA redirect script
- [x] **public/404.html** — Created GitHub Pages 404 redirect

## Followup Steps
- [x] Run `npm run build` to verify build succeeds ✅ **PASSED**
- [ ] Run `npm run deploy` to push to GitHub Pages
- [ ] Configure GitHub Pages source to "gh-pages" branch in repo settings

