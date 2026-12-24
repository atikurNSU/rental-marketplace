# Rental Marketplace

Rent or lend clothes and everyday items.

![Preview](preview.webp)

## Features

- Search, categories and sorting by price or rating
- Date picking with a check for days that are already booked
- Deposit and total worked out before you book
- Your own listings, with requests to approve or decline

## Run it

You need [Node.js](https://nodejs.org) 22.13 or newer. There are no packages to install.

```
git clone https://github.com/atikurNSU/rental-marketplace.git
cd rental-marketplace
npm start
```

Then open http://localhost:3002. The app starts with sample data. **Reset demo** at the bottom of the page brings it back.

If you open `index.html` without the server, the app still works but saves in the browser instead of the database.

## Database

The data is saved in a SQLite file, `data/app.db`, which is made the first time you start the app. It is not part of this repository.

- `items`: every listing with its price, deposit and owner
- `bookings`: who rented what, when and its status. A trigger stops two open bookings for the same item on the same day

The page sends its data to `/api/state` after each change, and the server saves it to these tables in one transaction. `meta` holds a version number, so an old tab cannot overwrite newer data. The app has one shared set of data and no user accounts, and the server only answers on your own computer.

## Files

- `index.html`, `rental.js`: the page, its screens and logic
- `kit.js`, `kit.css`: helpers and base styles
- `server.js`: the web server and API
- `schema.sql`, `db.js`: the tables, and the code that reads and writes them
- `test/`: tests, run with `npm test`

## About

Owner: [atikurNSU](https://github.com/atikurNSU)

The listings are sample data and there are no real payments.

The original project used Java and MySQL. That original code is not in this repository.
