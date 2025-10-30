import 'package:flutter/material.dart';

class CitySearchBar extends StatefulWidget {
  final Function(String) onCitySubmitted;
  
  const CitySearchBar({
    super.key,
    required this.onCitySubmitted,
  });

  @override
  State<CitySearchBar> createState() => _CitySearchBarState();
}

class _CitySearchBarState extends State<CitySearchBar> {
  final TextEditingController _controller = TextEditingController();

  void _submitCity() {
    final city = _controller.text.trim();
    if (city.isNotEmpty) {
      widget.onCitySubmitted(city);
      _controller.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Enter city name',
                filled: true,
                fillColor: const Color.fromARGB(255, 45, 40, 50),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                prefixIcon: const Icon(Icons.location_city),
              ),
              onSubmitted: (_) => _submitCity(),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 45, 40, 50),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.search, size: 28),
              onPressed: _submitCity,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}