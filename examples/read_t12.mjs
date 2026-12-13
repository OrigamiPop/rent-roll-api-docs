// ✦ OrigamiPop: imagined by a human, built by AI.
// Read a T-12 (CSV, XLSX or PDF) and print the summary. Node 18+, ORIGAMIPOP_KEY set.
import fs from 'node:fs';
import path from 'node:path';

const BASE = 'https://api.origamipop.app';
const H = { authorization: `Bearer ${process.env.ORIGAMIPOP_KEY}` };
const file = process.argv[2] || 't12.xlsx';

const form = new FormData();
form.append('file', new Blob([fs.readFileSync(file)]), path.basename(file));
const read = await (await fetch(`${BASE}/v1/reads`, { method: 'POST', headers: H, body: form })).json();
if (read.error) throw new Error(read.error.message);

let r;
do {
  await new Promise((ok) => setTimeout(ok, 4000));
  r = await (await fetch(`${BASE}/v1/reads/${read.id}`, { headers: H })).json();
} while (r.status === 'queued' || r.status === 'running');
console.log(r.status === 'done' ? r.summary : r.error.message);
