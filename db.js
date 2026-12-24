/* Moves the app's data between the page and the tables in schema.sql. */
module.exports = {
  port: 3002,
  page: 'rental.js',
  tables: ['bookings', 'items'],   // emptied in this order before each save
  load(all) {
    return {
      items: all('SELECT * FROM items ORDER BY rowid').map(i => ({ id: i.id, art: i.picture, name: i.name, cat: i.category, area: i.area, day: i.day_price, dep: i.deposit, rate: i.rating, owner: i.owner, text: i.description })),
      book: all('SELECT * FROM bookings ORDER BY rowid').map(b => ({ id: b.id, item: b.item_id, who: b.renter, from: b.from_day, to: b.to_day, cost: b.cost, state: b.status }))
    };
  },
  store(add, s) {
    s.items.forEach(i => add('items', { id: i.id, name: i.name, category: i.cat, area: i.area, day_price: i.day, deposit: i.dep, rating: i.rate, owner: i.owner, description: i.text, picture: i.art }));
    s.book.forEach(b => add('bookings', { id: b.id, item_id: b.item, renter: b.who, from_day: b.from, to_day: b.to, cost: b.cost, status: b.state }));
  }
};
