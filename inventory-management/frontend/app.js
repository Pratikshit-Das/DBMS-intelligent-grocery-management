// RNO: RA2311047010112
const apiBase = '/api';
async function fetchItems() {
  const res = await fetch(`${apiBase}/items`);
  const items = await res.json();
  const table = document.createElement('table');
  table.innerHTML = `
    <tr>
      <th>ID</th>
      <th>Product</th>
      <th>Qty</th>
      <th>Reorder</th>
      <th>Action</th>
    </tr>
  `;
  items.forEach(item => {
    const tr = document.createElement('tr');
    tr.innerHTML = `
      <td>${item.Item_ID}</td>
      <td>${item.Product_Name}</td>
      <td>${item.Qty}</td>
      <td>${item.Reorder_Level}</td>
      <td>
        <input type='number' id='q-${item.Item_ID}' value='${item.Qty}' />
        <button onclick='updateQty("${item.Item_ID}")'>Save</button>
      </td>
    `;
    table.appendChild(tr);
  });
  document.getElementById('app').innerHTML = '';
  document.getElementById('app').appendChild(table);
  fetchNotifications();
}
async function updateQty(id) {
  const qty = document.getElementById(`q-${id}`).value;
  await fetch(`${apiBase}/items/${id}`, {
    method: 'PUT',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ qty })
  });
  fetchItems();
}
async function fetchNotifications() {
  const res = await fetch(`${apiBase}/notifications`);
  const notes = await res.json();
  const div = document.createElement('div');
  div.innerHTML = '<h2>Notifications</h2>';
  notes.forEach(n => {
    const p = document.createElement('p');
    p.textContent = n.Message;
    div.appendChild(p);
  });
  document.getElementById('app').appendChild(div);
}
fetchItems();
