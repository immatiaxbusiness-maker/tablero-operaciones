// Le pasa a las páginas los datos de tu Supabase y el nombre de tu negocio (las variables de entorno de Vercel).
// La clave "anon" de Supabase es pública a propósito: lo que protege tus datos es el login y las reglas del SQL.
module.exports = (req, res) => {
  const cfg = {
    url: process.env.SUPABASE_URL || "",
    key: process.env.SUPABASE_ANON_KEY || "",
    nombre: process.env.NOMBRE_NEGOCIO || "Mi negocio",
    color: process.env.COLOR_MARCA || "#0a84ff",
  };
  res.setHeader("Content-Type", "application/javascript; charset=utf-8");
  res.setHeader("Cache-Control", "no-store");
  res.end("window.TABLERO_CFG=" + JSON.stringify(cfg) + ";");
};
