/*
  # Fix Course Content INSERT RLS Policy
  
  The previous INSERT policy uses WITH CHECK (true) which should allow all authenticated users.
  However, there might be an issue with USING clause. Let's ensure both USING and WITH CHECK are permissive.
*/

-- Drop all existing INSERT policies
DROP POLICY IF EXISTS "All authenticated can insert course content" ON course_content;

-- Create new INSERT policy with explicit USING and WITH CHECK
CREATE POLICY "Authenticated users can insert course content"
  ON course_content
  FOR INSERT
  TO authenticated
  WITH CHECK (true);
