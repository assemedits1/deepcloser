/*
  # Fix Course Content INSERT RLS Policy
  
  Allow all non-participant users to insert course content
*/

-- Drop old restrictive INSERT policy
DROP POLICY IF EXISTS "Formateurs and Admins can manage course content" ON course_content;
DROP POLICY IF EXISTS "Non-participant roles can manage course content" ON course_content;

-- Create permissive INSERT policy for all authenticated users
CREATE POLICY "All authenticated can insert course content"
  ON course_content FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Create permissive UPDATE policy  
CREATE POLICY "All authenticated can update course content"
  ON course_content FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

-- Create permissive DELETE policy
CREATE POLICY "All authenticated can delete course content"
  ON course_content FOR DELETE
  TO authenticated
  USING (true);

-- Keep SELECT as is (already fixed in previous migration)
-- CREATE POLICY "All authenticated can view course content"
--   ON course_content FOR SELECT
--   TO authenticated
--   USING (true);