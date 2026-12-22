# Grammarway 1 Academy

A responsive bilingual English-learning academy starter.

## Preview locally
Open `index.html in a browser. No build step is required.

## Included in this first version
- Responsive academy landing page.
- 20-unit learning path with sample bilingual lessons.
- Three sample interactive grammar practices.
- Local progress tracking in the current browser.
- Demo registration request flow and local admin approval panel (press **Alt + Shift + A** on a physical keyboard).

## Important: demo versus production
This first version is a front-end prototype. Registration requests, approvals and progress are stored only in the browser's localStorage. They are not shared between devices, are not secure, and do not create real user accounts. The admin panel shortcut is for demonstration only and is not access control.

Before inviting students, connect a real authentication and database service (planned: Supabase), enforce administrator approval on the server with database policies, and store student progress in the database. Never put service-role keys or private credentials in browser code.

## Next development steps
1. Confirm the exact Grammarway 1 unit index from the user's authorized course materials.
2. Replace provisional unit names and expand lessons with original explanations and exercises.
3. Configure Supabase authentication, profiles, pending/approved status, and row-level security.
4. Build a protected administrator dashboard and student accounts.
5. Deploy the site (for example, with Vercel) and configure environment variables.

## Content
Lesson explanations and practice prompts should be original. Use the course book as a syllabus reference; do not reproduce copyrighted pages or exercise sets verbatim.