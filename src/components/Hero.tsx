export function Hero() {
  return (
    <div className="relative bg-gradient-to-br from-green-50 to-emerald-100 overflow-hidden">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16 md:py-24">
        <div className="text-center">
          <h2 className="text-4xl md:text-6xl font-bold text-gray-900 mb-4">
            Dale vida a tu hogar
          </h2>
          <p className="text-xl md:text-2xl text-gray-700 mb-8 max-w-3xl mx-auto">
            Descubre nuestra colección de plantas hermosas y saludables,
            perfectas para cualquier espacio
          </p>
          <div className="flex flex-wrap justify-center gap-4 text-sm md:text-base">
            <div className="flex items-center gap-2 bg-white px-4 py-2 rounded-full shadow-sm">
              <span className="text-green-600 font-semibold">✓</span>
              <span className="text-gray-700">Envío gratis +$50</span>
            </div>
            <div className="flex items-center gap-2 bg-white px-4 py-2 rounded-full shadow-sm">
              <span className="text-green-600 font-semibold">✓</span>
              <span className="text-gray-700">Garantía de 30 días</span>
            </div>
            <div className="flex items-center gap-2 bg-white px-4 py-2 rounded-full shadow-sm">
              <span className="text-green-600 font-semibold">✓</span>
              <span className="text-gray-700">Guías de cuidado incluidas</span>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
