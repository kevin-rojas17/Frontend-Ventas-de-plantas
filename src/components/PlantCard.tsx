import { ShoppingCart, Droplets, Sun } from 'lucide-react';
import { Plant } from '../lib/supabase';

interface PlantCardProps {
  plant: Plant;
  onAddToCart: (plant: Plant) => void;
}

const difficultyColors = {
  easy: 'bg-green-100 text-green-800',
  medium: 'bg-yellow-100 text-yellow-800',
  hard: 'bg-red-100 text-red-800',
};

const difficultyLabels = {
  easy: 'Fácil',
  medium: 'Medio',
  hard: 'Difícil',
};

export function PlantCard({ plant, onAddToCart }: PlantCardProps) {
  return (
    <div className="bg-white rounded-xl shadow-md overflow-hidden hover:shadow-xl transition-shadow duration-300">
      <div className="relative h-64 overflow-hidden">
        <img
          src={plant.image_url}
          alt={plant.name}
          className="w-full h-full object-cover hover:scale-105 transition-transform duration-300"
        />
        <span
          className={`absolute top-3 right-3 px-3 py-1 rounded-full text-xs font-semibold ${
            difficultyColors[plant.difficulty as keyof typeof difficultyColors]
          }`}
        >
          {difficultyLabels[plant.difficulty as keyof typeof difficultyLabels]}
        </span>
      </div>

      <div className="p-5">
        <div className="mb-2">
          <h3 className="text-xl font-bold text-gray-900 mb-1">{plant.name}</h3>
          <p className="text-sm text-gray-500 italic">{plant.scientific_name}</p>
        </div>

        <p className="text-gray-600 text-sm mb-4 line-clamp-2">{plant.description}</p>

        <div className="flex gap-3 mb-4">
          <div className="flex items-center gap-1 text-xs text-gray-600">
            <Sun className="w-4 h-4 text-yellow-500" />
            <span className="line-clamp-1">{plant.light_requirements}</span>
          </div>
          <div className="flex items-center gap-1 text-xs text-gray-600">
            <Droplets className="w-4 h-4 text-blue-500" />
            <span className="line-clamp-1">{plant.water_requirements}</span>
          </div>
        </div>

        <div className="flex items-center justify-between">
          <div>
            <p className="text-2xl font-bold text-green-600">${plant.price.toFixed(2)}</p>
            <p className="text-xs text-gray-500">
              {plant.stock > 0 ? `${plant.stock} disponibles` : 'Agotado'}
            </p>
          </div>
          <button
            onClick={() => onAddToCart(plant)}
            disabled={plant.stock === 0}
            className="flex items-center gap-2 bg-green-600 text-white px-4 py-2 rounded-lg hover:bg-green-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
          >
            <ShoppingCart className="w-4 h-4" />
            <span className="font-medium">Agregar</span>
          </button>
        </div>
      </div>
    </div>
  );
}
