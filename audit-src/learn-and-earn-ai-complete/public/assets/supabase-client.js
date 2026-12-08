/* Shared database + account client for Learn and Earn AI.
   The anon key is a public browser key: data access is controlled by
   row-level security on the server, never by hiding this file. */
const SUPABASE_URL = 'https://oosneoognltqkglxoxnv.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9vc25lb29nbmx0cWtnbHhveG52Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTY3MTk2MDcsImV4cCI6MjExMjI5NTYwN30.L-kHrKJDDiclQMRGoKVm8ow7kn3cWkPhW7TpSOHmNbU';

window.leaDB = supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
  auth: { persistSession: true, storageKey: 'lea-auth-session', detectSessionInUrl: false }
});

/* Signed-in user or null; returns a Promise. */
window.leaUser = async function leaUser() {
  const { data } = await window.leaDB.auth.getUser();
  return data && data.user ? data.user : null;
};

/* Show a short-lived status message. kind: 'good' | 'bad' | '' */
window.leaMessage = function leaMessage(el, text, kind) {
  if (!el) return;
  el.textContent = text;
  el.classList.toggle('good', kind === 'good');
  el.classList.toggle('bad', kind === 'bad');
};
