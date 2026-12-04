export default function StatsStrip({ posts, countries, universities }) {
  const items = [
    [posts, "Scholarship guides", "Updated daily"],
    [universities, "University pages", "With official links"],
    [countries, "Countries covered", "UK, USA, Germany and more"],
  ];
  return (
    <div style={{background:"#F4F7F6",padding:"1rem 2rem 0"}}>
      <div style={{maxWidth:"1080px",margin:"0 auto",display:"grid",gridTemplateColumns:"repeat(auto-fit,minmax(200px,1fr))",gap:".75rem"}}>
        {items.map(([n,label,sub])=>(
          <div key={label} style={{background:"#fff",border:"1.5px solid #e2f0f0",borderRadius:"10px",padding:"1rem",textAlign:"center"}}>
            <div style={{fontSize:"1.6rem",fontWeight:900,color:"#0D6E6E"}}>{n}</div>
            <div style={{fontSize:"13px",fontWeight:700,color:"#0A2A2A"}}>{label}</div>
            <div style={{fontSize:"11px",color:"#6b7280"}}>{sub}</div>
          </div>
        ))}
      </div>
    </div>
  );
}
