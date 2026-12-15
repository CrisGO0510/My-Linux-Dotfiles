---
name: consultar-conocimiento
description: Use ONLY when the user explicitly asks to consult the project's knowledge sources (Azure DevOps wikis or the scraped Postman collection) — e.g. "consulta la wiki", "qué dice el lineamiento de X", "busca en la wiki/postman", "/consultar-conocimiento <pregunta>". Do not trigger on your own to gather context. Busca en las wikis de banco y rama y en los contratos de Postman y responde citando la fuente.
---

# Consultar fuentes de conocimiento (Linktic 419)

Fuentes, en orden de prioridad:

| Fuente | Ruta |
|---|---|
| Wiki banco | `~/Documents/linktic/conocimiento/wiki-banco` |
| Wiki rama | `~/Documents/linktic/conocimiento/wiki-rama` |
| Contratos Postman | `~/Documents/linktic/utilities/postman-scraper/419-depositos-judiciales/INDEX.md` |

1. Actualiza las wikis en paralelo: `GIT_TERMINAL_PROMPT=0 git -C <wiki> pull --ff-only -q`. Si falla, sigue con la copia local y avisa que puede estar desactualizada.
2. Busca con `rg -i -l` (nunca grep) solo en `*.md`, probando el término y sus variantes (singular/plural, con y sin tildes, código tipo `MENS-INFO-094` o `PR_F3_...`). Los nombres de archivo usan `-` por espacios y `%2D` por guion: `rg --files -g '*.md' <wiki> | rg -i <término>` encuentra páginas por título.
3. Para endpoints o contratos: `rg -i '<término>' INDEX.md` y abre solo el `.md` de la última columna (relativo a la carpeta del INDEX). No leas los endpoints en bloque.
4. Lee solo los archivos que coinciden, no carpetas enteras.
5. Prioridad cuando las fuentes difieren:
   - Lineamientos ("2. Lineamientos y Regulación"): manda **banco**. Usa rama solo para lo que banco no tiene o lo propio del portal rama (p.ej. Menú Rama).
   - Para lo demás, si la pregunta es del portal rama, prioriza wiki-rama; si es de banco, wiki-banco.
   - Si banco y rama dicen cosas distintas sobre lo mismo, muestra ambas y señala la diferencia.
6. Responde con lo que dice la fuente y cita cada dato con la ruta del archivo. Si no encuentras nada, dilo; no completes con suposiciones.
7. Si el contrato de Postman parece viejo, sugiere re-scrapear (`scrape-postman.ts`); no lo ejecutes sin permiso, porque borra la carpeta de salida antes de escribir.
