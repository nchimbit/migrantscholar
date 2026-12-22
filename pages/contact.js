export default function Contact() {
  const email = 'ismailnchimbi@gmail.com';
  return (
    <main style={{ maxWidth: 700, margin: '0 auto', padding: '2rem 1rem' }}>
      <h1>Contact Us</h1>
      <p>Questions, corrections or feedback about MigrantScholar? Email us:</p>
      <p><a href={`mailto:${email}`}>{email}</a></p>
    </main>
  );
}
