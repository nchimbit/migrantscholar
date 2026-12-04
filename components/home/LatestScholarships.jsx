import Link from "next/link";

const clean = (v, fallback) =>
  v && !/^(unknown|see guide|check official website)/i.test(String(v)) ? String(v) : fallback;

export default function LatestScholarships({ posts }) {
  return (
    <section style={{maxWidth:"1080px",margin:"0 auto",padding:"2rem 2rem 0"}}>
      <div style={{display:"flex",justifyContent:"space-between",alignItems:"center",marginBottom:"1rem"}}>
        <h2 style={{fontSize:"1.25rem",fontWeight:800,color:"#0A2A2A"}}>Latest Scholarships</h2>
        <Link href="/blog" style={{fontSize:"12px",fontWeight:700,color:"#0D6E6E",textDecoration:"none"}}>View all →</Link>
      </div>
      <div style={{display:"grid",gridTemplateColumns:"repeat(auto-fit,minmax(260px,1fr))",gap:"1rem"}}>
        {posts.map(p=>(
          <article key={p.slug} style={{background:"#fff",border:"1.5px solid #e2f0f0",borderRadius:"10px",padding:"1rem",display:"flex",flexDirection:"column",gap:".4rem"}}>
            <div style={{display:"flex",gap:".4rem",flexWrap:"wrap"}}>
              <span style={{fontSize:"10px",fontWeight:700,background:"#E6F4F1",color:"#0D6E6E",padding:"2px 8px",borderRadius:"4px"}}>{p.country}</span>
              {p.type && <span style={{fontSize:"10px",fontWeight:700,background:"#FFF7ED",color:"#92400E",padding:"2px 8px",borderRadius:"4px"}}>{p.type}</span>}
            </div>
            <h3 style={{fontSize:".9rem",fontWeight:700,color:"#0A2A2A",lineHeight:1.35}}>{p.title}</h3>
            <div style={{fontSize:"11px",color:"#374151"}}>Deadline: {clean(p.deadline,"Check official website")}</div>
            <div style={{fontSize:"11px",color:"#6b7280"}}>Last reviewed: {p.lastReviewed || new Date(p.date).toLocaleDateString("en-GB",{day:"numeric",month:"short",year:"numeric"})}</div>
            <Link href={`/blog/${p.slug}`} style={{marginTop:"auto",background:"#0D6E6E",color:"#fff",textAlign:"center",padding:"7px",borderRadius:"6px",fontSize:"12px",fontWeight:700,textDecoration:"none"}}>View scholarship →</Link>
          </article>
        ))}
      </div>
    </section>
  );
}
