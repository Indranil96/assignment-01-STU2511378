## Normalization Justification
In the orders_flat.csv dataset, all information such as customer details, product information, sales representatives, and order data is stored in a single table. While this structure may appear simple at first, it leads to several practical problems when managing real-world data.

One major issue is data redundancy. For example, the same customer information such as customer_name, customer_email, and customer_city appears repeatedly for every order placed by that customer. Similarly, product details like product_name, category, and unit_price are repeated in every row where the product appears. This redundancy increases storage usage and makes the dataset harder to maintain.

Another problem occurs during updates. If a customer's email address changes, it must be updated in every row where that customer appears. Missing even one row can lead to inconsistent data. This is known as an update anomaly.

Insert and delete anomalies are also common in such designs. For instance, it becomes difficult to store information about a new product unless an order for that product exists. Similarly, deleting the only order containing a particular product may remove all information about that product.

Normalization solves these problems by dividing the dataset into related tables such as Customers, Products, Sales Representatives, and Orders. Each table stores information about a single entity, reducing redundancy and improving data integrity.

Therefore, normalization is not over-engineering but a necessary step to maintain a scalable and reliable database system.