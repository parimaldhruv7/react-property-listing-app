import { Property } from '../lib/supabase';

interface PropertyCardProps {
  property: Property;
  onView: (property: Property) => void;
}

export function PropertyCard({ property, onView }: PropertyCardProps) {
  return (
    <div className="bg-white border border-gray-200 rounded-lg p-4 shadow-sm hover:shadow-md transition-shadow">
      <h3 className="font-semibold text-lg mb-1">{property.name}</h3>
      <p className="text-gray-600 text-sm mb-2">{property.location}</p>
      <p className="text-gray-700 text-sm mb-3 line-clamp-2">{property.description}</p>
      <div className="flex items-center justify-between">
        <p className="font-bold text-lg">${property.price.toLocaleString()}</p>
        <button
          onClick={() => onView(property)}
          className="bg-blue-600 text-white px-4 py-1.5 rounded text-sm font-medium hover:bg-blue-700 transition-colors"
        >
          View
        </button>
      </div>
    </div>
  );
}
