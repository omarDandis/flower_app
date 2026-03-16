class Item {
  String name;
  String image;
  double price;
  String location;

  Item({required this.name ,required this.image, required this.price, this.location = "main branch"});
}

final List<Item> items = [
  Item(image: "assets/images/flower1.jpg", price: 12.99, location: "USA", name: "Red Rose"),
  Item(image: "assets/images/flower2.jpg", price: 15.99, location: "Canada", name: "Tulip"),
  Item(image: "assets/images/flower3.jpg", price: 9.99, location: "UK", name: "Daisy"),
  Item(image: "assets/images/flower4.jpg", price: 20.00, location: "Germany", name: "Sunflower"),
  Item(image: "assets/images/flower5.jpg", price: 11.49, location: "France", name: "Lily"),
  Item(image: "assets/images/flower6.jpg", price: 14.29, location: "Italy", name: "Orchid"),
  Item(image: "assets/images/flower7.jpg", price: 13.99, location: "Spain", name: "Carnation"),
  Item(image: "assets/images/flower8.jpg", price: 16.75, location: "Netherlands", name: "Chrysanthemum"),
  Item(image: "assets/images/flower9.jpg", price: 18.50, location: "Sweden",  name: "Peony"),
  Item(image: "assets/images/flower10.jpg", price: 10.99, location: "Norway", name: "Hydrangea"),
  Item(image: "assets/images/flower11.jpg", price: 22.00, location: "Denmark", name: "Azalea"),
  Item(image: "assets/images/flower12.jpg", price: 17.89, location: "Finland", name: "Begonia"),
  Item(image: "assets/images/flower13.jpg", price: 19.99, location: "Switzerland", name: "Iris"),
  Item(image: "assets/images/flower14.jpg", price: 19.99, location: "Austria", name: "Jasmine"),
  Item(image: "assets/images/flower15.jpg", price: 21.49, location: "Belgium", name: "Marigold"),
  Item(image: "assets/images/flower16.jpg", price: 22.49, location: "Ireland", name: "Violet"),
  Item(image: "assets/images/flower17.jpg", price: 9.49, location: "Portugal", name: "Zinnia"),
  Item(image: "assets/images/flower18.jpg", price: 21.49, location: "Greece", name: "Camellia"),
  Item(image: "assets/images/flower19.jpg", price: 19.99, name: "Freesia"),
  Item(image: "assets/images/flower20.jpg", price: 24.49, location: "Czech Republic", name: "Gardenia"),
  Item(image: "assets/images/flower21.jpg", price: 12.49, location: "Hungary", name: "Lavender"),
  Item(image: "assets/images/flower22.jpg", price: 17.49, location: "Slovakia", name: "Magnolia"),
];
