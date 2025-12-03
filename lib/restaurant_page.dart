import 'package:flutter/material.dart';

class RestaurantsPage extends StatefulWidget {
  const RestaurantsPage({super.key});

  @override
  State<RestaurantsPage> createState() => _RestaurantsPageState();
}

class _RestaurantsPageState extends State<RestaurantsPage> {
  int _currentIndex = 1; // Bijvoorbeeld 'Restaurants' index

  // Hard-coded restaurants
  final List<Map<String, dynamic>> restaurants = [
    {
      "name": "Burger Bar",
      "type": "Fast Food",
      "rating": 4.5,
      "distance": "50m",
      "time": "5-10 min",
      "items": [
        {"name": "Classic Burger", "tokens": 25, "selected": false},
        {"name": "Fries", "tokens": 10, "selected": false},
        {"name": "Milkshake", "tokens": 15, "selected": false},
      ]
    },
    {
      "name": "Pizza Corner",
      "type": "Italian",
      "rating": 4.7,
      "distance": "80m",
      "time": "10-15 min",
      "items": [
        {"name": "Margherita", "tokens": 20, "selected": false},
        {"name": "Pepperoni", "tokens": 25, "selected": false},
        {"name": "Garlic Bread", "tokens": 10, "selected": false},
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      ////////////////////////
      ///     HEADER       ///
      ////////////////////////
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF7F00FF),
                    Color(0xFFE100FF),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Restaurants",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Bestel eten met je tokens",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            ///////////////////////////
            ///   RESTAURANT LIST   ///
            ///////////////////////////
            ...restaurants.map((restaurant) {
              return _restaurantCard(restaurant);
            }).toList(),

            const SizedBox(height: 80),
          ],
        ),
      ),

      ///////////////////////////
      ///   BOTTOM NAV BAR    ///
      ///////////////////////////
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() => _currentIndex = i);

          // Voeg navigatie toe zodra de andere pagina's er zijn
          if (i == 0) Navigator.pushNamed(context, '/home');
        },
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: "Tokens"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Kaart"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Vrienden"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profiel"),
        ],
      ),
    );
  }

  //////////////////////////////////////
  /// RESTAURANT CARD WIDGET BUILDER ///
  //////////////////////////////////////
  Widget _restaurantCard(Map<String, dynamic> restaurant) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      padding: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //////////////////////
          /// IMAGE HOLDER  ///
          //////////////////////
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(22),
                topRight: Radius.circular(22),
              ),
            ),
            child: const Center(
              child: Icon(Icons.image, size: 60, color: Colors.grey),
            ),
          ),

          const SizedBox(height: 20),

          ////////////////////
          /// NAME + TYPE  ///
          ////////////////////
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      restaurant["name"],
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      restaurant["type"],
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),

                // Rating badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.yellow[700],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star,
                          size: 18, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        restaurant["rating"].toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          ////////////////////////
          ///  DISTANCE + TIME  ///
          ////////////////////////
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                const Icon(Icons.place, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  restaurant["distance"],
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(width: 20),
                const Icon(Icons.access_time, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  restaurant["time"],
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          //////////////////////
          ///   ITEMS LIST   ///
          //////////////////////
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              "Populaire items:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 10),

          ...restaurant["items"].map<Widget>((item) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: CheckboxListTile(
                  title: Text("${item['name']} - ${item['tokens']} tokens"),
                  value: item["selected"],
                  onChanged: (v) {
                    setState(() {
                      item["selected"] = v;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ),
            );
          }).toList(),

          const SizedBox(height: 15),

          //////////////////////////
          ///   BUTTONS SECTION  ///
          //////////////////////////
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                // Bestel nu (gradient)
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Bestel nu",
                        style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Annuleer
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.black54),
                    ),
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Annuleer",
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}