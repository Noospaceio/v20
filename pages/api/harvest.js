// pages/api/harvest.js
import { createClient } from '@supabase/supabase-js';

const supabase = createClient(process.env.SUPABASE_URL, process.env.SUPABASE_SERVICE_ROLE_KEY);

export default async function handler(req, res) {
  if (req.method !== 'POST') return res.status(405).json({ error: 'Method not allowed' });
  const { wallet } = req.body;
  if (!wallet) return res.status(400).json({ error: 'wallet missing' });

  // read balance
  const { data: b, error } = await supabase.from('balances').select('amount').eq('wallet', wallet).single();
  if (error) return res.status(500).json({ error: error.message });
  if (!b || b.amount <= 0) return res.status(400).json({ error: 'no balance' });

  // create harvest request
  await supabase.from('harvest_requests').insert([{ wallet, amount: b.amount }]);
  return res.json({ ok: true, amount: b.amount });
}
