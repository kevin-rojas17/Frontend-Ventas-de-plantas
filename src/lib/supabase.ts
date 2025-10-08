import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

export const supabase = createClient(supabaseUrl, supabaseAnonKey);

export interface Plant {
  id: string;
  name: string;
  scientific_name: string;
  description: string;
  price: number;
  image_url: string;
  category: string;
  difficulty: string;
  light_requirements: string;
  water_requirements: string;
  stock: number;
  created_at: string;
}

export interface CartItem extends Plant {
  quantity: number;
}
