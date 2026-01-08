# Solo Leveling

This repository contains the initial scaffold for the "Solo Leveling" project  a training/quests app inspired by Solo Leveling. The project is organized as a monorepo with two main folders:

- web: Next.js application (React) for the web interface.
- mobile: Expo (React Native) application for mobile devices.

This is an initial scaffold. Next steps:

1. Configure Supabase project and add environment variables (.env.local for web, .env for mobile).
2. Implement authentication (Email/Password + Google) using Supabase Auth.
3. Create database schema for users, task_templates, user_tasks and seed sample tasks.
4. Implement Dashboard, Tasks list, Task detail, Create Task, and User Profile screens.
5. Add RTL support and Arabic translations.
6. Configure CI and automatic deployments (Vercel for web, Expo builds for mobile).
