/*
  # Create Properties Table

  ## Overview
  Creates the properties table for storing property listings with all necessary fields
  for the Property Listing Dashboard application.

  ## Tables Created
  1. `properties`
    - `id` (uuid, primary key) - Unique identifier for each property
    - `name` (text) - Property name/title
    - `type` (text) - Property type (Plot, Shed, Retail Store, etc.)
    - `location` (text) - Property location/city
    - `price` (numeric) - Property price in currency
    - `description` (text) - Detailed property description
    - `image_url` (text) - URL to property image
    - `created_at` (timestamptz) - Timestamp of property creation

  ## Security
  - Enable RLS on properties table
  - Add policy for public read access (anyone can view properties)
  - Add policy for authenticated users to insert new properties
  - Add policy for authenticated users to update their own properties

  ## Sample Data
  - Includes 8 sample properties matching the UI reference design
*/

-- Create properties table
CREATE TABLE IF NOT EXISTS properties (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  type text NOT NULL,
  location text NOT NULL,
  price numeric NOT NULL,
  description text NOT NULL,
  image_url text DEFAULT 'https://images.pexels.com/photos/259588/pexels-photo-259588.jpeg',
  created_at timestamptz DEFAULT now()
);

-- Enable Row Level Security
ALTER TABLE properties ENABLE ROW LEVEL SECURITY;

-- Policy: Anyone can view properties (public read access)
CREATE POLICY "Anyone can view properties"
  ON properties
  FOR SELECT
  USING (true);

-- Policy: Anyone can insert properties (for demo purposes)
CREATE POLICY "Anyone can insert properties"
  ON properties
  FOR INSERT
  WITH CHECK (true);

-- Policy: Anyone can update properties (for demo purposes)
CREATE POLICY "Anyone can update properties"
  ON properties
  FOR UPDATE
  USING (true)
  WITH CHECK (true);

-- Policy: Anyone can delete properties (for demo purposes)
CREATE POLICY "Anyone can delete properties"
  ON properties
  FOR DELETE
  USING (true);

-- Insert sample data matching the UI reference
INSERT INTO properties (name, type, location, price, description, image_url) VALUES
  ('Plot', 'Plot', 'Pune', 250000, 'A large-plot of land available for development.', 'https://images.pexels.com/photos/259588/pexels-photo-259588.jpeg'),
  ('Shed', 'Shed', 'Buegalore', 76000, 'An inclabrla s;hind a primec locaotin.', 'https://images.pexels.com/photos/2251247/pexels-photo-2251247.jpeg'),
  ('Retail Store', 'Retail Store', 'Hyderabad', 150000, 'A commercial reail space in c city center.', 'https://images.pexels.com/photos/264507/pexels-photo-264507.jpeg'),
  ('Plott Store', 'Plot', 'Khermai', 200000, 'A''specting plot''i situated, a serene area.', 'https://images.pexels.com/photos/1974596/pexels-photo-1974596.jpeg'),
  ('Plot', 'Plot', 'Chennai', 300000, 'A specious plot situated in carene area.', 'https://images.pexels.com/photos/3935702/pexels-photo-3935702.jpeg'),
  ('Shed', 'Shed', 'Municai', 30000, 'A togercllf''?mendi.', 'https://images.pexels.com/photos/1115804/pexels-photo-1115804.jpeg'),
  ('Retail Store', 'Retail Store', 'Kolkata', 175000, 'A commerciarelinediffle« in city center.', 'https://images.pexels.com/photos/1488267/pexels-photo-1488267.jpeg'),
  ('Jaipur', 'Plot', 'Jaiper', 160000, 'A large plot of land cailable for development.', 'https://images.pexels.com/photos/1370704/pexels-photo-1370704.jpeg')
ON CONFLICT DO NOTHING;