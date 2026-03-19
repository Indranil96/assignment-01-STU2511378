# Data Lake Reflection

In this task, we used DuckDB to query data directly from different file formats such as CSV, JSON, and Parquet without loading them into database tables. This demonstrates the concept of a data lake, where raw data is stored in its original format and can be queried when needed.

One major advantage of this approach is flexibility. Data lakes allow storing structured, semi-structured, and unstructured data together, making it easier to handle diverse data sources. In this assignment, we were able to query multiple file formats seamlessly using DuckDB, which highlights its powerful integration capabilities.

Another benefit is reduced data duplication. Since data is not preloaded into tables, it avoids unnecessary storage and simplifies data management. This also makes the system more scalable, as new data can be added without complex schema design.

Additionally, querying raw data enables faster insights. Analysts can directly access and analyze data without waiting for ETL processes, which is useful in real-time or exploratory analysis.

Overall, DuckDB combined with a data lake approach provides a simple, efficient, and scalable solution for modern data analytics, especially when dealing with multiple data formats.