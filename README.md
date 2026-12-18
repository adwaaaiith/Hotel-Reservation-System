# Hotel reservation system | MySQL
All names and data are fictional. Currency is EUR. One hotel, one room per reservation, one lead guest, one staff member and zero or more payments per stay.

## Workbench
Extract the ZIP. Open each .sql file with + > Open Script. Select the entire script and click Run. Stop on any error. Use an empty hotel reservation system schema. Do not overwrite existing work.
1. 01 creates or selects the schema. Skip if already created.
2. 02 creates six tables. Run once. Refresh Schemas.
3. 03 inserts sample rows. Run once. Expect five reservations.
4. 03b_update_names.sql updates the guest names to Gayle, Chris, Holland and Tom. It updates staff names to Drake and Steve, adds Kevin, and assigns reservations 3 and 5 to Kevin. Run only once after 03_sample_data.sql.
5. 04 contains six queries. Select each complete query separately for screenshots. B returns 102, 201 and 301. C shows balances of 0, 0, 300 and 400. D returns 510 for November and 100 for December. E returns Gayle. F used room_dates in testing, but the optimizer may choose differently.
6. 05 demonstrates insert, read, update and delete in one session. Run the whole script together. Expect phone 00999 followed by remaining = 0. Rollback leaves no demo guest. Auto-increment IDs may skip.

## Design and tests
Open ER.svg in a browser. PK identifies a row. FK references another table. Each child has one parent per arrow, each parent can have zero or many children.
Room types share capacity and list price. A reservation stores the agreed price so later price changes do not rewrite history. Payment totals are calculated before joining so split payments never multiply the room charge.
Query B treats checkout as exclusive. Room 101 overlaps, 102 has a cancelled reservation, 202 is out of service and 301 starts on departure day. Change departure to January 15 to verify 301 disappears.
The availability search alone cannot prevent conflicting inserts. A future booking workflow should lock the room row and check overlaps within a transaction. Refunds and multiple rooms per booking are outside this model.
## Video Demonstration

Watch the Hotel Reservation System demonstration: https://drive.google.com/file/d/11-pzRkCzvm503awIFQ_ShJxv4W0SoWYW/view?usp=sharing 
