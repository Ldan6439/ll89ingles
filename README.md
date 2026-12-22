# Grammarway 1 Academy

A responsive bilingual English-learning academy starter.

## Preview locally
Open `index.html in a browser. No build step is required.

## Included in this first version
- Responsive academy landing page.
- 20-unit learning path in the book's index order, with revision checkpoints after Units 5, 10, 15 and 20.
- Original bilingual sample lessons and practice for the first three units.
- Three sample interactive grammar practices.
- Local progress tracking in the current browser.
- Demo registration request flow and local admin approval panel (press **Alt + Shift + A** on a physical keyboard).

## Important: demo versus production
This first version is a front-end prototype. Registration requests, approvals and progress are stored only in the browser's localStorage. They are not shared between devices, are not secure, and do not create real user accounts. The admin panel shortcut is for demonstration only and is not access control.

Before inviting students, connect a real authentication and database service (planned: Supabase), enforce administrator approval on the server with database policies, and store student progress in the database. Never put service-role keys or private credentials in browser code.

## Next development steps
1. Expand original bilingual lessons and practice for all 20 units and four revision checkpoints.
2. Configure Supabase authentication, profiles, pending/approved status, and row-level security.
3. Build a protected administrator dashboard and student accounts.
4. Store student progress centrally and add learning analytics.
5. Deploy the site (for example, with Vercel) and configure environment variables.

## Content
Lesson explanations and practice prompts should be original. Use the course book as a syllabus reference; do not reproduce copyrighted pages or exercise sets verbatim.