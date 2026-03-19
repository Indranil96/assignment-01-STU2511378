# Task 1.1: Anomaly Analysis of orders_flat.csv
## Update Anomaly

In the orders_flat.csv dataset, customer, product, and sales representative information is repeated across multiple rows for every order.

If any information needs to be updated, such as a customer's email or a product price, it must be updated in multiple rows. If some rows are missed during the update, inconsistent data may occur.

Example:
If a customer's email changes and the customer has placed multiple orders, the email must be updated in every row where that customer appears.
## Insert Anomaly

In the flat table structure, it is difficult to insert new information about customers, products, or sales representatives unless an order exists.

For example, if a new product is introduced but has not yet been ordered, it cannot be inserted into the table without creating a dummy order record.

This makes the database design inefficient for storing independent information.
## Delete Anomaly

In a flat table structure, deleting a row may unintentionally remove important information about customers, products, or sales representatives.

For example, if the only order containing a particular product is deleted, all information about that product will also be lost from the database.

Similarly, deleting the last order of a customer would remove all details about that customer.
