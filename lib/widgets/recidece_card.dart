import 'package:flutter/material.dart';

import '../models/residence_model.dart';

class ResidenceCard extends StatelessWidget {
  final ResidenceModel residence;
  final VoidCallback? onTap;

  const ResidenceCard({super.key, required this.residence, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(12),

          child: Row(
            children: [
              // IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(12),

                child:
                    residence.imageUrl != null && residence.imageUrl!.isNotEmpty
                    ? Image.network(
                        residence.imageUrl!,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,

                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 80,
                            height: 80,
                            color: Colors.brown.shade100,

                            child: const Icon(
                              Icons.home,
                              size: 40,
                              color: Colors.brown,
                            ),
                          );
                        },
                      )
                    : Container(
                        width: 80,
                        height: 80,
                        color: Colors.brown.shade100,

                        child: const Icon(
                          Icons.home,
                          size: 40,
                          color: Colors.brown,
                        ),
                      ),
              ),

              const SizedBox(width: 12),

              // CONTENT
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      residence.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      residence.address,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'Rp ${residence.price}',
                      style: const TextStyle(
                        color: Colors.brown,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text('⭐ ${residence.rating}'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
