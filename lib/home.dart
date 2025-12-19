import 'package:flutter/material.dart';
import 'details.dart';
import 'cars_model.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}


class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final List<Car> cars = [
    Car(
      image:"assets/images/Toyota_Corolla_E70_4_door_sedan.jpg",
      title: "Toyota Corolla E70",
      price: 120,
      production: "1979 - 1987",
      engine: "1.3 / 1.5 / 1.6 L",
      cylinders: "4",
      power: "60 - 75 HP",
      drive: "RWD",
      transmission: "Manual / Automatic",
    ),
    Car(
      image:"assets/images/Mercedes-G-CLASS.jpg",
      title:"Mercedes G CLASS",
      price: 300,
      production: "2015 - 2023",
      engine: "4.0 L V8",
      cylinders: "8",
      power: "416 HP",
      drive: "AWD",
      transmission: "Automatic",
    ),
    Car(
      image:"assets/images/Nissan-Altima.jpg",
      title:"Nissan Altima",
      price: 180,
      production: "2019 - 2023",
      engine: "2.5 L",
      cylinders: "4",
      power: "188 HP",
      drive: "FWD",
      transmission: "Automatic (CVT)",
    ),
    Car(
      image: "assets/images/Mercedes-AMG-GT3.jpg",
      title: "Mercedes-AMG GT3",
      price: 500,
      production: "2016 - Present",
      engine: "6.3 L V8",
      cylinders: "8",
      power: "550+ HP",
      drive: "RWD",
      transmission: "6-Speed Sequential",
    ),
    Car(
      image: "assets/images/Hyundai-Tucson.jpg",
      title: "Hyundai Tucson",
      price: 200,
      production: "2021 - Present",
      engine: "2.0 L",
      cylinders: "4",
      power: "156 HP",
      drive: "FWD / AWD",
      transmission: "Automatic",
    ),
    Car(
      image: "assets/images/Honda_Civic.jpg",
      title: "Honda Civic",
      price: 170,
      production: "2019 - Present",
      engine: "2.0 L",
      cylinders: "4",
      power: "158 HP",
      drive: "FWD",
      transmission: "Automatic / Manual",
    ),
    Car(
      image: "assets/images/Chevrolet-Camaro.jpg",
      title: "Chevrolet Camaro",
      price: 350,
      production: "2018 - Present",
      engine: "6.2 L V8",
      cylinders: "8",
      power: "455 HP",
      drive: "RWD",
      transmission: "Manual / Automatic",
    ),
    Car(
      image: "assets/images/BMW-3-Series.jpg",
      title: "BMW 3 Series",
      price: 250,
      production: "2019 - Present",
      engine: "2.0 L Turbo",
      cylinders: "4",
      power: "255 HP",
      drive: "RWD / AWD",
      transmission: "Automatic",
    ),
    Car(
      image: "assets/images/Audi_A4.jpg",
      title: "Audi A4",
      price: 270,
      production: "2016 - Present",
      engine: "2.0 L Turbo",
      cylinders: "4",
      power: "201 - 261 HP",
      drive: "FWD / Quattro (AWD)",
      transmission: "Automatic",
    ),
  ];

  String searchText = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar: AppBar(
        title: const Text("Cars Application"),
        centerTitle: true,
      ),


      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [

            TextField(
              decoration: InputDecoration(
                hintText: "Search Car",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value.toLowerCase();
                });
              },
            ),

            const SizedBox(height: 10),


            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.0,
                ),
                itemCount: cars.length,
                itemBuilder: (context, index) {
                  final car=cars[index];

                  if (!car.title.toLowerCase().contains(searchText))
                  {
                    return const SizedBox.shrink();
                  }

                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [

                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(10),
                            ),
                            child: Image.asset(
                              car.image,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        ),

                        const SizedBox(height: 5),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Text(
                            car.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                         Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 6),
                          child: SizedBox(
                            width: double.infinity,
                            height: 36,
                            child: ElevatedButton.icon(
                              icon: const Icon(
                                Icons.info_outline,
                                size: 16,
                                color: Colors.white,
                              ),
                              label: const Text("Details",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueAccent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                elevation: 3,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailsPage(
                                       car: car,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
