import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../models/product_list.dart';

class FarmerScreen extends StatefulWidget {
  const FarmerScreen({super.key});

  @override
  State<FarmerScreen> createState() => _FarmerScreenState();
}

class _FarmerScreenState extends State<FarmerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  final Map<String, String> _vegetableData = {
    'Tomatoes': 'assets/tomato.png',
    'Potatoes': 'assets/potato.png',
    'Onions': 'assets/onion.png',
    'Carrots': 'assets/carrot.png',
    'Cabbage': 'assets/cabbage.png',
    'Cauliflower': 'assets/cauliflower.png',
    'Brinjal': 'assets/brinjal.png',
    'Okra': 'assets/okra.png',
    'Spinach': 'assets/spinach.png',
    'Cucumber': 'assets/cucumber.png',
  };

  String _selectedVegetable = 'Tomatoes'; 

  @override
  void dispose() {
    _priceController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submitProduct() {
    final newProduct = Product(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _selectedVegetable,
      image: _vegetableData[_selectedVegetable]!,
      pricePerKg: double.parse(_priceController.text),
      farmLocation: _locationController.text,
      farmerName: "Current Farmer", 
      description: _descriptionController.text,
    );

    Provider.of<ProductList>(context, listen: false).addProduct(newProduct);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${newProduct.name} listed successfully!'),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {},
        ),
      ),
    );
    
    _formKey.currentState?.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Your Produce'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                value: _selectedVegetable,
                decoration: InputDecoration(
                  labelText: 'Select Vegetable',
                  prefixIcon: const Icon(Icons.eco),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                items: _vegetableData.keys.map((String vegetable) {
                  return DropdownMenuItem<String>(
                    value: vegetable,
                    child: Row(
                      children: [
                        Image.asset(
                          _vegetableData[vegetable]!,
                          width: 30,
                          height: 30,
                          errorBuilder: (_, __, ___) => 
                              const Icon(Icons.eco, size: 30),
                        ),
                        const SizedBox(width: 10),
                        Text(vegetable),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedVegetable = value!;
                  });
                },
                validator: (value) =>
                    value == null ? 'Please select a vegetable' : null,
              ),

              const SizedBox(height: 20),


              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Price per kg (₹)',
                  prefixIcon: const Icon(Icons.attach_money),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter price';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Enter valid price';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),


              TextFormField(
                controller: _locationController,
                decoration: InputDecoration(
                  labelText: 'Farm Location',
                  prefixIcon: const Icon(Icons.location_on),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter location' : null,
              ),

              const SizedBox(height: 20),


              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Description (Optional)',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),

              const SizedBox(height: 30),


              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('List This Product'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _submitProduct();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}