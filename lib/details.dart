import 'package:flutter/material.dart';
import 'success.dart';
import 'cars_model.dart';

class DetailsPage extends StatefulWidget {
  final Car car;

  const DetailsPage({
    super.key,
    required this.car,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  String fromHour = "0:00";
  String toHour = "1:00";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Car Details"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Image.asset(
                  widget.car.image,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 20),
                Text(
                  widget.car.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "${widget.car.price} EGP / Hour",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 20),
                 
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailRow(
                            "Production Year:", widget.car.production),
                        const SizedBox(height: 8),
                        _buildDetailRow("Engine:", widget.car.engine),
                        const SizedBox(height: 8),
                        _buildDetailRow("Cylinders:", widget.car.cylinders),
                        const SizedBox(height: 8),
                        _buildDetailRow("Power:", widget.car.power),
                        const SizedBox(height: 8),
                        _buildDetailRow("Drive:", widget.car.drive),
                        const SizedBox(height: 8),
                        _buildDetailRow("Transmission:", widget.car.transmission),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: fromHour,
                        decoration: const InputDecoration(
                          labelText: "From",
                          border: OutlineInputBorder(),
                        ),
                        items: List.generate(
                          24,
                              (i) => DropdownMenuItem(
                            value: "$i:00",
                            child: Text("$i:00"),
                          ),
                        ),
                        onChanged: (v) => setState(() => fromHour = v!),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: toHour,
                        decoration: const InputDecoration(
                          labelText: "To",
                          border: OutlineInputBorder(),
                        ),
                        items: List.generate(
                          24,
                              (i) => DropdownMenuItem(
                            value: "$i:00",
                            child: Text("$i:00"),
                          ),
                        ),
                        onChanged: (v) => setState(() => toHour = v!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Column(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(15),
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: Colors.green,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SuccessPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Book Now",
                        style: TextStyle(
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 45),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Return",
                        style: TextStyle(
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),  
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}