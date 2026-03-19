// OP1: Insert documents into collection

db.products.insertMany([
  {
    name: "Laptop",
    category: "Electronics",
    price: 55000,
    brand: "Dell"
  },
  {
    name: "T-Shirt",
    category: "Clothing",
    price: 1200,
    sizes: ["S", "M", "L"]
  },
  {
    name: "Milk",
    category: "Groceries",
    price: 60,
    expiry_date: "2025-01-10"
  }
]);
// OP2: Find all products in Electronics category with price greater than 20000

db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});
// OP3: Find grocery items with expiry date before 2025-01-01

db.products.find({
  category: "Groceries",
  expiry_date: { $lt: "2025-01-01" }
});
// OP4: Update price of Laptop by adding a discount field

db.products.updateOne(
  { name: "Laptop" },
  { $set: { discount_percent: 10 } }
);
// OP5: Create index on category field

db.products.createIndex({ category: 1 });