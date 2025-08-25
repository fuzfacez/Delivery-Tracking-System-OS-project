# Delivery Tracker (C + MySQL)

A small order tracking system written in C with MySQL integration.  
The project consists of two console applications:  
- `sender.c` — places a new order and saves it into the database.  
- `receiver.c` — checks order status by a tracking number.  

##  Installation
1. Install **MySQL** and create a database (e.g., `OSproject`).  
2. Import the SQL schema:  
   ```bash
   mysql -u root -p OSPproject < sql/schema.sql
Compile the programs:

bash
gcc src/sender.c -o sender -lmysqlclient
gcc src/receiver.c -o receiver -lmysqlclient
Run the applications:

bash

./sender
./receiver