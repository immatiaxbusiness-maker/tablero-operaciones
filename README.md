# Tablero de operaciones

Plantilla para manejar tu negocio y el de tus clientas en un solo lugar:

- **Tablero** (`/`): estrategia, roadmap, tareas, clientas, procesos, skills y plantillas.
- **Content OS** (`/os`): estrategia de marca, calendario y piezas de contenido.
- **CRM de ventas** (`/crm`): agendas, llamadas, pagos y números.
- **Guía** (`/guia`): cómo funciona y cómo se instala, paso a paso.

## Instalarlo (con la extensión de Claude en Chrome)

Abre `/guia` y sigue el paso 2: tiene el pedido listo para pegarle a tu Claude. En resumen:

1. Crea un proyecto en [Supabase](https://supabase.com) y corre `supabase.sql` en el SQL Editor.
2. Crea tu usuario en Authentication → Users → Add user (con "Auto Confirm User").
3. Sube esta plantilla a Vercel con el botón de abajo y llena las 4 variables:
   - `SUPABASE_URL`: el Project URL (Project Settings → API)
   - `SUPABASE_ANON_KEY`: la clave anon o publishable (nunca la service_role)
   - `NOMBRE_NEGOCIO`: el nombre de tu negocio
   - `COLOR_MARCA`: tu color, por ejemplo `#0a84ff`

[![Deploy](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https%3A%2F%2Fgithub.com%2Fimmatiaxbusiness-maker%2Ftablero-operaciones&env=SUPABASE_URL,SUPABASE_ANON_KEY,NOMBRE_NEGOCIO,COLOR_MARCA&project-name=tablero-operaciones&repository-name=tablero-operaciones)

Sin las variables de Supabase funciona en **modo demo**: guarda solo en el navegador.

## Cómo está hecho

Páginas HTML sin compilar (`index.html`, `os.html`, `crm.html`, `guia.html`), las plantillas en `plantillas/`, y una
función (`api/config.js`) que les pasa los datos de Supabase desde las variables de Vercel. Los datos solo los ve
quien entra con usuario y contraseña (reglas en `supabase.sql`).
