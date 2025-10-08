/*
  # Plants Store Database Schema

  1. New Tables
    - `plants`
      - `id` (uuid, primary key)
      - `name` (text) - Plant name
      - `scientific_name` (text) - Scientific/botanical name
      - `description` (text) - Detailed description
      - `price` (numeric) - Price in dollars
      - `image_url` (text) - Image URL from Pexels
      - `category` (text) - Plant category (indoor, outdoor, succulent, etc.)
      - `difficulty` (text) - Care difficulty (easy, medium, hard)
      - `light_requirements` (text) - Light needs
      - `water_requirements` (text) - Watering frequency
      - `stock` (integer) - Available quantity
      - `created_at` (timestamptz)
    
    - `orders`
      - `id` (uuid, primary key)
      - `customer_name` (text)
      - `customer_email` (text)
      - `customer_phone` (text)
      - `shipping_address` (text)
      - `total_amount` (numeric)
      - `status` (text) - Order status
      - `created_at` (timestamptz)
    
    - `order_items`
      - `id` (uuid, primary key)
      - `order_id` (uuid, foreign key)
      - `plant_id` (uuid, foreign key)
      - `quantity` (integer)
      - `unit_price` (numeric)
      - `created_at` (timestamptz)

  2. Security
    - Enable RLS on all tables
    - Public read access for plants (catalog browsing)
    - No direct write access (orders will be handled through edge functions)
*/

-- Create plants table
CREATE TABLE IF NOT EXISTS plants (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  scientific_name text,
  description text NOT NULL,
  price numeric(10,2) NOT NULL CHECK (price >= 0),
  image_url text NOT NULL,
  category text NOT NULL,
  difficulty text NOT NULL DEFAULT 'medium',
  light_requirements text NOT NULL,
  water_requirements text NOT NULL,
  stock integer NOT NULL DEFAULT 0 CHECK (stock >= 0),
  created_at timestamptz DEFAULT now()
);

-- Create orders table
CREATE TABLE IF NOT EXISTS orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_name text NOT NULL,
  customer_email text NOT NULL,
  customer_phone text,
  shipping_address text NOT NULL,
  total_amount numeric(10,2) NOT NULL CHECK (total_amount >= 0),
  status text NOT NULL DEFAULT 'pending',
  created_at timestamptz DEFAULT now()
);

-- Create order_items table
CREATE TABLE IF NOT EXISTS order_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
  plant_id uuid NOT NULL REFERENCES plants(id),
  quantity integer NOT NULL CHECK (quantity > 0),
  unit_price numeric(10,2) NOT NULL CHECK (unit_price >= 0),
  created_at timestamptz DEFAULT now()
);

-- Enable RLS
ALTER TABLE plants ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;

-- Plants policies (public read access)
CREATE POLICY "Anyone can view plants"
  ON plants FOR SELECT
  USING (true);

-- Orders policies (no direct access, will use edge functions)
CREATE POLICY "No direct access to orders"
  ON orders FOR SELECT
  USING (false);

-- Order items policies (no direct access)
CREATE POLICY "No direct access to order_items"
  ON order_items FOR SELECT
  USING (false);

-- Insert sample plants data
INSERT INTO plants (name, scientific_name, description, price, image_url, category, difficulty, light_requirements, water_requirements, stock) VALUES
('Monstera Deliciosa', 'Monstera deliciosa', 'Una planta tropical icónica con hojas fenestradas grandes y brillantes. Perfecta para dar un toque tropical a cualquier espacio interior.', 45.99, 'https://images.pexels.com/photos/6208087/pexels-photo-6208087.jpeg', 'indoor', 'easy', 'Luz indirecta brillante', 'Regar cuando la tierra esté seca', 25),
('Suculenta Echeveria', 'Echeveria elegans', 'Hermosa suculenta en forma de roseta con hojas carnosas de color verde azulado. Ideal para principiantes y espacios pequeños.', 12.99, 'https://images.pexels.com/photos/1084199/pexels-photo-1084199.jpeg', 'succulent', 'easy', 'Luz solar directa o brillante', 'Regar cada 2-3 semanas', 50),
('Helecho de Boston', 'Nephrolepis exaltata', 'Elegante helecho con frondas arqueadas y delicadas. Perfecto para colgar o colocar en pedestales, aporta frescura y elegancia.', 28.99, 'https://images.pexels.com/photos/4503267/pexels-photo-4503267.jpeg', 'indoor', 'medium', 'Luz indirecta media a brillante', 'Mantener húmedo constantemente', 30),
('Cactus San Pedro', 'Echinopsis pachanoi', 'Cactus columnar de rápido crecimiento con hermosas flores nocturnas. Resistente y de bajo mantenimiento.', 35.50, 'https://images.pexels.com/photos/1459495/pexels-photo-1459495.jpeg', 'succulent', 'easy', 'Luz solar plena', 'Regar cada 3-4 semanas', 15),
('Pothos Dorado', 'Epipremnum aureum', 'Planta trepadora de hojas en forma de corazón con variegación dorada. Extremadamente fácil de cuidar y purifica el aire.', 18.99, 'https://images.pexels.com/photos/7084309/pexels-photo-7084309.jpeg', 'indoor', 'easy', 'Luz baja a brillante indirecta', 'Regar cuando esté seco', 40),
('Lavanda', 'Lavandula angustifolia', 'Aromática planta mediterránea con flores púrpuras fragantes. Perfecta para jardines exteriores y repeler insectos.', 22.99, 'https://images.pexels.com/photos/1034885/pexels-photo-1034885.jpeg', 'outdoor', 'medium', 'Luz solar plena', 'Regar moderadamente', 35),
('Calathea Ornata', 'Calathea ornata', 'Planta de interior con hojas decorativas rayadas en rosa sobre verde oscuro. Sus hojas se mueven durante el día.', 32.99, 'https://images.pexels.com/photos/6208086/pexels-photo-6208086.jpeg', 'indoor', 'hard', 'Luz indirecta media', 'Mantener húmedo con agua filtrada', 20),
('Aloe Vera', 'Aloe barbadensis', 'Suculenta medicinal conocida por sus propiedades curativas. Fácil de cuidar y útil para quemaduras y cuidado de la piel.', 16.50, 'https://images.pexels.com/photos/4750274/pexels-photo-4750274.jpeg', 'succulent', 'easy', 'Luz brillante indirecta', 'Regar cada 2-3 semanas', 45),
('Rosa del Desierto', 'Adenium obesum', 'Suculenta única con tronco hinchado y flores rosadas vibrantes. Una verdadera declaración de belleza exótica.', 42.00, 'https://images.pexels.com/photos/1214390/pexels-photo-1214390.jpeg', 'succulent', 'medium', 'Luz solar plena', 'Regar cuando esté completamente seco', 12),
('Ficus Lyrata', 'Ficus lyrata', 'Árbol de interior con hojas grandes en forma de violín. Una planta de declaración perfecta para espacios amplios.', 65.99, 'https://images.pexels.com/photos/6208589/pexels-photo-6208589.jpeg', 'indoor', 'medium', 'Luz indirecta brillante', 'Regar cuando 2cm superiores estén secos', 18),
('Bambú de la Suerte', 'Dracaena sanderiana', 'Planta de interior popular que puede crecer en agua o tierra. Símbolo de buena fortuna y prosperidad.', 14.99, 'https://images.pexels.com/photos/4425171/pexels-photo-4425171.jpeg', 'indoor', 'easy', 'Luz indirecta baja a media', 'Cambiar agua semanalmente o regar regularmente', 55),
('Geranio', 'Pelargonium', 'Planta de exterior con flores abundantes en varios colores. Perfecta para balcones y jardines soleados.', 19.99, 'https://images.pexels.com/photos/56866/garden-flowers-butterfly-yellow.jpg', 'outdoor', 'easy', 'Luz solar plena', 'Regar regularmente en verano', 40);