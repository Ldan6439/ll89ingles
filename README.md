# Academia de inglés Lic. Idalis Blanco y Lic. Luis Leonel Rosabales Alumno ayudante Liam Luis

Academia web bilingüe (español/inglés) basada en el temario de Grammar Way 1.\n\n**Docentes:** Lic. Idalis Blanco y Lic. Luis Leonel Rosabales.  \n**Alumno ayudante:** Liam Luis.

## Course prototype
- Responsive academy landing page and 20-unit learning path.
- Revision checkpoints after Units 5, 10, 15 and 20.
- Original bilingual explanations, examples and interactive grammar questions for all 20 units.
- Correct/incorrect feedback and completion tracking.

## Supabase account integration
The frontend now includes Supabase Auth integration, pending student registration, administrator approval, sign-in/sign-out, and cloud progress persistence.

**It is not live until Supabase is configured.** Follow [SUPABASE_SETUP.md](SUPABASE_SETUP.md):
1. Run [supabase/schema.sql](supabase/schema.sql) in the Supabase SQL Editor.
2. Add the Supabase Project URL and public anon/publishable key to `supabase-config.js`.
3. Register your own account, confirm its email, and promote that account to the first administrator using the one-time SQL statement documented in the schema/setup guide.

New public registrations are always assigned the student role and pending status. Administrator approval is enforced by database functions and Row Level Security. Never put a `service_role` key, secret key, or database password in browser code or GitHub.

## Current limitations / production checklist
- Supabase project URL and public key still need to be supplied in `supabase-config.js`.
- The first administrator must be bootstrapped manually in the Supabase SQL Editor.
- Configure the production site URL and email delivery under Supabase Authentication settings.
- Full cumulative revision assessments, a richer student dashboard, password reset UX, and production deployment remain future work.
- The frontend lesson completion currently saves unit-level completion; quiz attempt history and detailed analytics are not yet stored.

## Content
The book is used as a syllabus reference. Lesson explanations, examples and practice prompts are original; copyrighted pages and exercise sets are not reproduced verbatim.
