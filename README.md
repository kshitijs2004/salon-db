# Salon Appointment Scheduler

A Bash script that lets customers book salon appointments from the command line. It talks to a PostgreSQL database to show the available services, look up or register customers by phone number, and save the appointment.

## Features

- Shows a numbered menu of services pulled from the database
- Re-prompts until a valid service is chosen
- Recognises returning customers by phone number
- Registers new customers (phone and name) automatically
- Saves the appointment with the customer, service and requested time
- Escapes single quotes in user input so names like `O'Brien` don't break the SQL

## How It Works

1. The script lists all services from the `services` table.
2. The customer picks a service by number. Invalid input shows the menu again.
3. The customer enters their phone number.
   - If it exists in `customers`, their name is reused.
   - If not, the script asks for their name and creates a new customer.
4. The customer enters the time they want.
5. The appointment is inserted into `appointments` and a confirmation is printed.

## Database

The script connects to a PostgreSQL database named `salon` as the user `kshitijs2004`. It uses three tables:

| Table | Columns |
|-------|---------|
| `customers` | `customer_id` (PK), `phone` (unique), `name` |
| `services` | `service_id` (PK), `name` |
| `appointments` | `appointment_id` (PK), `customer_id` (FK), `service_id` (FK), `time` |

Example schema:

```sql
CREATE DATABASE salon;
\c salon

CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  phone VARCHAR(20) UNIQUE NOT NULL,
  name VARCHAR(50) NOT NULL
);

CREATE TABLE services (
  service_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL
);

CREATE TABLE appointments (
  appointment_id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL REFERENCES customers(customer_id),
  service_id INT NOT NULL REFERENCES services(service_id),
  time VARCHAR(30) NOT NULL
);

INSERT INTO services (name) VALUES ('cut'), ('color'), ('perm'), ('style'), ('trim');
```

## Getting Started

### Prerequisites

- Bash
- [PostgreSQL](https://www.postgresql.org/download/) with the `psql` client
- A `salon` database and a `kshitijs2004` user with access to it

### Setup

1. Clone the repository:

   ```bash
   git clone https://github.com/<kshitijs2004>/<fcc--salon-db>.git
   cd <fcc--salon-db>
   ```

2. Create the database and tables (see the schema above):

   ```bash
   psql -U postgres -f salon.sql
   ```

3. Make the script executable:

   ```bash
   chmod +x salon.sh
   ```

### Usage

```bash
./salon.sh
```

## Example Session

```
 ~~~~~ MY SALON ~~~~~

Welcome to My Salon, how can I help you?

1) cut
2) color
3) perm
4) style
5) trim
2

What's your phone number?
555-555-5555

I don't have a record for that phone number, what's your name?
Alex

What time would you like your color, Alex?
10:30

I have put you down for a color at 10:30, Alex.
```

## Configuration

The connection settings are at the top of `salon.sh`. Change them if your database setup is different:

```bash
PSQL="psql --username=freecodecamp --dbname=salon -t --no-align -c"
```

## Built With

- Bash
- PostgreSQL

## License

This project is open source and available under the [MIT License](LICENSE).
