-- Remove the public INSERT policy
DROP POLICY "Anyone can sign up for waitlist" ON public.waitlist_signups;

-- Create a service-role-only insert policy (no public access)
-- The edge function uses service_role key, so it bypasses RLS entirely.
-- We just need to ensure no one else can read/write directly.
CREATE POLICY "No public access" ON public.waitlist_signups FOR ALL USING (false) WITH CHECK (false);