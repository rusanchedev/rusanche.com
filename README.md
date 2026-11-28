# rusanche.com — Portfolio

Web personal de Rubén: trayectoria en electrónica, proyectos de programación y homelab.
Web estática hecha con [Astro](https://astro.build), publicada en GitHub Pages con el dominio rusanche.com.

## Arrancar en local

```bash
npm install
npm run dev      # http://localhost:4321
npm run build    # genera dist/
```

## Estructura

```
src/pages/index.astro         Página única (toda la web, por ahora)
public/CNAME                  Dominio personalizado: rusanche.com
public/favicon.svg            Logotipo (icono de chip)
.github/workflows/deploy.yml  Publica en GitHub Pages en cada push a main
astro.config.mjs              site: https://rusanche.com
```

## Publicar en GitHub Pages (pendiente)

1. Crear repositorio vacío en GitHub (propuesto: `rusanchedev/rusanche.com`).
2. `git remote add origin https://github.com/rusanchedev/rusanche.com.git` y `git push -u origin main`.
3. En el repo: Settings → Pages → Source: **GitHub Actions**.
4. DNS de rusanche.com:
   - 4 registros `A` en `@`: 185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153
   - `CNAME` `www` → `rusanchedev.github.io`
   - Ojo: si hoy `@` apunta al homelab, deja de hacerlo. Los demás subdominios no se tocan.
5. En Settings → Pages, marcar **Enforce HTTPS** cuando aparezca disponible.

## Diseño

Diseño de referencia en Claude (lienzo): https://claude.ai/artifact/2XgVxPnF16KtmVEzeEVBPf
Documento de decisiones y textos: https://claude.ai/artifact/XFSkpTqrNALHx65n4DYSBT
