import '../models/product.dart';

final List<Product> dummyProducts = [
  Product(
    id: '1',
    name: 'Tomatoes',
    image: 'assets/tomato.png',
    pricePerKg: 45.0,
    farmLocation: 'Nashik, Maharashtra',
    farmerName: 'Rajesh Patel',
    description: 'Fresh organic tomatoes from our farm',
  ),
  Product(
    id: '2',
    name: 'Potatoes',
    image: 'assets/potato.png',
    pricePerKg: 25.0,
    farmLocation: 'Punjab',
    farmerName: 'Singh Farms',
    description: 'High quality potatoes',
  ),
  // Add more vegetables (20-25 items)
  Product(
    id: '3',
    name: 'Onions',
    image: 'assets/onion.png',
    pricePerKg: 30.0,
    farmLocation: 'Maharashtra',
    farmerName: 'Desai Farms',
  ),
  Product(
    id: '4',
    name: 'Carrots',
    image: 'assets/carrot.png',
    pricePerKg: 40.0,
    farmLocation: 'Karnataka',
    farmerName: 'Reddy Farms',
  ),
  Product(
    id: '5',
    name: 'Cabbage',
    image: 'assets/cabbage.png',
    pricePerKg: 20.0,
    farmLocation: 'West Bengal',
    farmerName: 'Ghosh Farms',
  ),
  Product(
    id: '6',
    name: 'Cauliflower',
    image: 'assets/cauliflower.png',
    pricePerKg: 35.0,
    farmLocation: 'Punjab',
    farmerName: 'Kaur Farms',
  ),
  Product(
    id: '7',
    name: 'Brinjal',
    image: 'assets/brinjal.png',
    pricePerKg: 30.0,
    farmLocation: 'Uttar Pradesh',
    farmerName: 'Yadav Farms',
  ),
  Product(
    id: '8',
    name: 'Okra',
    image: 'assets/okra.png',
    pricePerKg: 50.0,
    farmLocation: 'Andhra Pradesh',
    farmerName: 'Rao Farms',
  ),
  Product(
    id: '9',
    name: 'Spinach',
    image: 'assets/spinach.png',
    pricePerKg: 25.0,
    farmLocation: 'Haryana',
    farmerName: 'Choudhary Farms',
  ),
  Product(
    id: '10',
    name: 'Cucumber',
    image: 'assets/cucumber.png',
    pricePerKg: 30.0,
    farmLocation: 'Tamil Nadu',
    farmerName: 'Iyer Farms',
  ),
  // Add more items to reach 20-25
];

final List<String> vegetableImages = [
  'assets/tomato.png',
  'assets/potato.png',
  'assets/onion.png',
  'assets/carrot.png',
  'assets/cabbage.png',
  'assets/cauliflower.png',
  'assets/brinjal.png',
  'assets/okra.png',
  'assets/spinach.png',
  'assets/cucumber.png',
  // Add more image paths
];