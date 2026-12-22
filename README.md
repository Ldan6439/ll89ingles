# Grammarway 1 Academy

A responsive bilingual (Spanish/English) web academy starter based on the 20-unit Grammar Way 1 syllabus.

## Preview locally
Open `index.html` in a browser. No build step is required.

## Current prototype
- Responsive academy landing page and complete 20-unit learning path.
- Revision checkpoints after Units 5, 10, 15 and 20.
- Original bilingual explanations, examples and interactive grammar questions for all 20 units.
- Correct/incorrect feedback and local completion tracking in the current browser.
- Demo registration request flow and local admin approval panel (press **Alt + Shift + A** on a physical keyboard).

The unit lessons are present. The revision checkpoints are currently course-navigation markers; full cumulative revision assessments still need to be implemented.

## Important: demo versus production
This is a front-end prototype, not yet a production academy. Registration requests, approvals and progress are stored only in the browser's `localStorage`; they are not shared between devices and are not secure. The admin shortcut is for demonstration only and is not access control. Login currently does not authenticate real users.

Before inviting students, connect a real authentication and database service (planned: Supabase), enforce administrator approval on the server with database policies, and store student progress centrally. Never put service-role keys or private credentials in browser code.

## Next development steps
1. Build the four cumulative revision assessments.
2. Configure Supabase authentication, profiles, pending/approved status, and row-level security.
3. Build a protected administrator dashboard and student accounts.
4. Store student progress centrally and add learning analytics.
5. Deploy the site and configure production environment variables.

## Content
The book is used as a syllabus reference. Lesson explanations, examples and practice prompts are original; copyrighted pages and exercise sets are not reproduced verbatim.
