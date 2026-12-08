# kultra_megastore_audit.sql
# Kultra Megastore (KMS) Sales & Logistics Audit — PostgreSQL

## Project Overview
Built and queried a relational database in **PostgreSQL 18 (pgAdmin 4)** covering **8,399 retail orders** alongside order return records to evaluate category revenue, high-value customer segments, return risks, and shipping cost efficiency.

## Tools & SQL Skills Demonstrated
* **PostgreSQL / pgAdmin 4:** Data type standardization (`ALTER TABLE`, `USING`, `NULLIF`, `TO_DATE`)
* **Querying & Analysis:** Multi-table `INNER JOIN`, Subqueries, Aggregations (`SUM`, `COUNT`, `AVG`, `ROUND`), `GROUP BY`, `ORDER BY`, Filtering (`WHERE`, `LOWER`, `BETWEEN`)

## Key Business Findings
* **Top Revenue Driver:** **Technology** led all product categories with **$5.9M** in total sales.
* **Regional Concentration:** **Prairie, West, and Ontario** generated the strongest sales (Ontario appliance sales alone reached **$202,346**).
* **Key Accounts:** **Emily Phan** was the highest-profit Consumer customer (**$34,005** net profit), while **Dennis Kane** led Small Business revenue and **Adam Hart** led Corporate order volume.
* **Return Risk:** Joining `kms_final` with `order_status` identified **573 returned orders** across segments, signaling a need for B2B quality and transit-damage controls.
* **Shipping Cost Misalignment:** **228 Critical-priority orders** were dispatched via slow **Delivery Truck** while costly **Express Air** was overused on non-critical orders—highlighting clear freight savings from priority-based shipping rules.

## Query & Output Preview
![SQL Query Output](IMG-20260731-WA0005%20%281%29.jpg)
