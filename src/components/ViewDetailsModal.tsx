import { X } from 'lucide-react';
import { Property } from '../lib/supabase';

interface ViewDetailsModalProps {
  property: Property | null;
  isOpen: boolean;
  onClose: () => void;
}

export function ViewDetailsModal({ property, isOpen, onClose }: ViewDetailsModalProps) {
  if (!isOpen || !property) return null;

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div className="bg-white rounded-lg p-6 w-full max-w-2xl relative">
        <button
          onClick={onClose}
          className="absolute top-4 right-4 text-gray-400 hover:text-gray-600"
        >
          <X size={24} />
        </button>

        <h2 className="text-2xl font-bold mb-6">View Details</h2>

        <div className="grid md:grid-cols-2 gap-6">
          <div>
            <img
              src={property.image_url}
              alt={property.name}
              className="w-full h-48 object-cover rounded-lg mb-4"
            />
            <p className="text-gray-700">{property.description}</p>
          </div>

          <div>
            <h3 className="text-xl font-bold mb-2">{property.name}</h3>
            <div className="space-y-2 text-gray-700">
              <p>
                <span className="font-medium">Location:</span> {property.location}
              </p>
              <p>
                <span className="font-medium">Price:</span> ${property.price.toLocaleString()}
              </p>
              <p>
                <span className="font-medium">Type:</span> {property.type}
              </p>
            </div>

            <button
              onClick={onClose}
              className="mt-6 w-full bg-blue-600 text-white py-2.5 rounded-md font-medium hover:bg-blue-700 transition-colors"
            >
              Close
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
