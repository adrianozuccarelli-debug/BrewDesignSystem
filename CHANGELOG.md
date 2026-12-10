# Changelog

## 2.15.0 — 2026-12-10
- **Demos · fix de botones**: se corrige el botón **«Ver documentación»** (el texto quedaba invisible por un choque de especificidad CSS con `.demo-foot a`; ahora el texto blanco se ve) y se **invierte el orden**: primero **«Copiar link»**, después **«Ver documentación»** (en card, modal y página watch).

## 2.14.0 — 2026-12-10
- **Demos · botones**: **«Ver documentación»** pasa a ser el botón **principal** de cada video (en la card, el modal y la página watch), reemplazando a **«Abrir en Drive / Abrir en Loom»** (eliminado). **«Copiar link»** queda como botón **secundario**.

## 2.13.0 — 2026-12-10
- **Demos · reproductor en modal (modo teatro)**: al dar play, el video se abre **grande y centrado sobre la página**, sin salir de Demos de producto y **sin pantalla completa**. Se cierra con la **✕**, tocando el fondo o con **Esc**.
- **Compartir con preview (tipo YouTube)**: cada demo suma un botón **«Copiar link»** (en la card y en el modal). El link apunta a una **página «watch» estática** por video (`/d/<slug>.html`) con meta tags **Open Graph** (miniatura, título y resumen), así al pegarlo en WhatsApp/Slack/Twitter se ve la **miniatura**. Nota técnica: hace falta una página estática porque los crawlers no ejecutan el JS de la SPA ni leen el `#`.
- Las páginas watch se regeneran desde `data/demos.json` con **`scripts/gen-demo-pages.ps1`** (se corre en cada publicación de demos).

## 2.12.0 — 2026-12-10
- **Demos**: las nuevas demos aparecen **al instante**. Los datos del sitio (`data/*.json`) se piden siempre frescos (`cache: no-store` + parámetro anti-caché), así se evita que el CDN de GitHub sirva una copia vieja ~10 min. Ya no hay que esperar ni forzar recarga para ver una demo recién publicada.
- Publicadas las primeras demos: **Actualización Octubre** (Loom) y **Actualización Diciembre** (Drive) de Growlat Data Marketing.

## 2.11.0 — 2026-12-10
- **Grabador**: la ficha para publicar queda **siempre visible debajo de la config** (antes solo aparecía después de grabar). Así se crea y se copia la ficha en el mismo lugar, se haya grabado o no.
- **Cache-busting** en CSS/JS (`?v=2.11.0`): después de publicar, los cambios del sitio se ven al instante, sin tener que forzar recarga (Ctrl+F5). El número se bumpea en cada release.

## 2.10.0 — 2026-12-10
- **Formulario accesible sin grabar**: la ficha para sumar una demo se abre directo desde el menú de plataforma → **«Sumar un video»** (o `grabador/#publicar`), sin tener que grabar primero. Pensado para videos que ya tenés en **Drive o Loom**. Suma un campo de **Duración** manual.
- Se **quitó la sección «Cómo se suma una demo»** de la página de Demos.

## 2.9.0 — 2026-12-10
- **Demos**: soporte de **Loom**. Además de Google Drive, se puede publicar un video pegando el link de Loom (`loom.com/share/…`): la card lo embebe (`loom.com/embed/…`) y el footer muestra «Abrir en Loom». El reproductor pasó a ser agnóstico de proveedor (campo `loomId` en la ficha, en vez de `driveId`).

## 2.8.0 — 2026-12-10
- **Grabador**: **autorretrato de cámara en vivo** en la pantalla de grabación — ahora te ves mientras grabás, no solo en el video final.
- **Grabar demo** se movió al **menú de plataforma** (arriba a la derecha): se separó la funcionalidad de grabar de la página de **Demos**, que queda solo para ver las demos.
- **Cards de demos** rediseñadas: **miniatura** (imagen propia), **resumen** de qué se trata el video y un link de **Documentación de producto** (etiqueta + URL), en vez del link de Figma.
- La ficha del grabador (`data/demos.json`) suma los campos `summary`, `thumb`, `docUrl` y `docLabel`.

## 2.7.0 — 2026-12-09
- **Grabador de demos**: la cámara ahora se **incrusta en el video por software**, compositando pantalla + cámara en un `canvas` y grabando ese canvas. La burbuja de cámara sale **siempre** en la grabación —en cualquier navegador y aunque compartas una sola pestaña o ventana—, sin depender del Document Picture-in-Picture. La ventanita flotante de Chrome/Edge queda solo como controles.

## 2.6.0 — 2026-12-09
- Nueva página **Demos de producto** (`#/demos`): galería de videos guardados en Drive, con plataforma, ticket de Jira y duración. El video se carga recién al darle play.
- Nuevo **grabador de demos** (`grabador/`): pantalla, cámara y micrófono sin límite de tiempo, con burbuja de cámara flotante (Document Picture-in-Picture), pausa y descarga en MP4 (WebM donde el navegador no graba MP4). Genera la ficha para `data/demos.json`.
- Los videos no se suben al repo; la carpeta de Drive se configura en `data/demos.json` (`driveFolder`).

## 2.5.0 — 2026-12-01
- Drawer: por defecto sin máscara, también Filtros y Resumen de campaña; la máscara queda solo para configuraciones que piden atención. Nueva regla: el slot Contenido se alinea arriba.
- Card de filtros (Filter Bar) pasa a Parcial con preview, tokens, tipografía e implementación: una sola línea, botón «+» que abre el Drawer «Filtros» y archivados por la opción «Archivada» del Select Estado (MID-2395).
- Button · Menú: opción destructiva Eliminar última, en rojo (error/color) y con divider (surface/border-subtle) antes (MID-2380).
- Badge Mark: deja de estar reservado a la suscripción marketing y se usa como un badge más.
- Formularios: label en label/form y texto del input en body/md (Inputs, Select y DatePicker, MID-2340). Module Card: título en module/title.

## 2.4.0 — 2026-11-25
- La sección **Arquitectura** suma Growlat App (solo con esa plataforma): `#/arquitectura-gdm` embebe `arquitectura/growlat-app/index.html`, con capturas, observaciones de UX, pendientes y diferencias con Growlat Conversations.
- Capturas de producción con datos personales, token y selector de proyecto difuminados; Back Office fuera del alcance publicado.

## 2.3.0 — 2026-11-06
- Nueva sección **Arquitectura** (solo Growlat Conversations): `#/arquitectura-gc` embebe `arquitectura/growlat-conversations/index.html`, el árbol navegable de la arquitectura de la información con capturas, observaciones de UX y pendientes.
- Capturas con datos personales y URLs internas difuminados; Back Office fuera del alcance publicado.

## 2.2.1 — 2026-11-06
- El changelog del sitio (data/site.json) suma 2.1.1 y 2.2.0, que solo estaban en este archivo.
- Discrepancias abiertas actualizadas tras revisar el sitio contra Figma.
- Introducción con primario y acción primaria por plataforma; texto de radios según Figma; aclaración en Descargas.
- Se agrega .nojekyll.

## 2.2.0 — 2026-11-06
- Todos los componentes diseñados en Figma tienen preview, tokens de color y reglas en el sitio (19 fichas).
- Previews nuevos: Button · Menú, Inputs, Select y MultiSelect, Checkbox, SelectButton, Paginator, Badge y Chip, Tag, Nota, Alert, Drawer, Dialog, Tabs, Steps, Option Card, Card de usuario, DataTable y Subnavegación. Button se rehízo según Figma (Primario, Secundario y Peligro + Icon Button).
- Migradas al formato v2: Inputs, Select, SelectButton, Paginator, Tag, Alert, Dialog, Tabs, Steps, Option Card, DataTable y Subnavegación (estado «Parcial»: en Figma faltan Tokens, Tipografía e Implementación, que el sitio toma del componente).
- Los previews usan los tokens semánticos como variables CSS (`var(--t-…)`) y cambian con la plataforma elegida.
- Se quitaron las páginas v1 de Inputs y DataTable.

## 2.1.1 — 2026-11-06
- Semáforo: se suman los tokens `status/*` (Óptimo blue/600 · Bien green/600 · Atención yellow/600 con texto yellow/700 · Crítico red/600 · Sin dato ds-neutral/300), leídos de Figma. Antes las muestras salían vacías.
- Semáforo: preview nuevo con estados con dot (Growlat App), sin dot (Growlat Conversations) y ejemplo en la tabla de Segmentos Dinámicos.
- Badge y Chip: tokens `badge/supervisor/*` y `badge/campaign/solid` agregados; referencias genéricas `<estado>` reemplazadas por un ejemplo real.

## 2.1.0 — 2026-11-05
- Nueva sección Casos UX con el primer caso: MID-2361 · Vista previa de alcance (4 rondas de prueba, 17 personas, versión final en 4, 6 y 9 cifras).
- Drawer, Badge y Chip, y Nota migrados al formato v2 con tokens y reglas de Figma.
- Nuevo: Semáforo (ex Vigencia) e Insight Chip documentados desde Figma.
- Nuevo: Card de usuario (CON-1864).
- Button y Button · Menú: alto 33 px según Figma. Checkbox, Radio y Toggle documentados.
- Card de filtros: reglas actualizadas.
- Las fichas con tokens o reglas ya no muestran “Todavía no está documentado”.
- Discrepancias nuevas entre Figma y la exportación de tokens.

## 2.0.0 — 2026-10-15
- Sitio reestructurado: contenido en `data/`, generado desde Figma.
- Tokens y tipografía leídos de la exportación de variables y estilos de Figma.
- Renombre: Convos → Growlat Conversations; Growlat → Growlat App.
- 42 fichas de componentes y patrones con estado, reglas y pendientes.
- Button migrado al formato v2; el resto conserva el contenido v1 marcado como desactualizado.
- Páginas nuevas: Cómo se actualiza, Estado de la documentación, Spacing y radios, Changelog.

## 1.0.0 — 2026-03
- Primera versión: Buttons, Inputs, Badges, DataTable, Nota, Overlays, Feedback y Client Card.
