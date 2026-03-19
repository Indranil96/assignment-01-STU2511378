# Design Justification

## Storage Systems

The architecture uses multiple storage systems to efficiently handle different types of data. A Data Lake is used to store raw data such as ICU sensor data, doctor notes, and billing information in its original format. This allows flexibility and scalability, as both structured and unstructured data can be stored together. A Data Warehouse is used for storing cleaned and structured data, which supports analytical queries and reporting such as monthly hospital reports and performance dashboards. A Vector Database is used to store embeddings of doctor notes and patient history, enabling semantic search and natural language queries. This is particularly useful for allowing doctors to query patient data using plain English.

## OLTP vs OLAP Boundary

The system separates transactional and analytical workloads clearly. OLTP (Online Transaction Processing) systems handle real-time operations such as patient registration, billing updates, and ICU monitoring data. These systems require fast and reliable transactions. OLAP (Online Analytical Processing) begins once data is processed and stored in the Data Warehouse. OLAP systems are used for analysis, reporting, and decision-making, such as predicting patient readmission and generating reports. This separation ensures that heavy analytical queries do not affect the performance of real-time systems.

## Trade-offs

One of the main trade-offs of this architecture is increased complexity. Using multiple systems such as a Data Lake, Data Warehouse, and Vector Database requires proper integration and management. Maintaining data consistency across systems can be challenging. Another trade-off is higher infrastructure cost due to multiple storage and processing layers. However, these challenges are justified by the benefits. The system becomes more scalable, flexible, and capable of handling diverse data types. It also enables advanced AI features such as natural language queries and predictive analytics. Overall, the advantages outweigh the complexity, making this architecture suitable for a modern healthcare system.