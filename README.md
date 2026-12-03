# Sitio web de Cristhian Pettico

Sitio personal hecho con [Quarto](https://quarto.org), en inglés y español, publicado en GitHub Pages.

- Inglés: `https://cristhian-pettico.github.io/`
- Español: `https://cristhian-pettico.github.io/es/`

## Subirlo a GitHub sin publicarlo todavía

GitHub Pages gratis solo publica sitios de repositorios **públicos**, y el sitio publicado lo puede ver cualquiera. Por eso el plan es:

1. Creá el repositorio `cristhian-pettico.github.io` como **Private**, sin README, sin .gitignore y sin licencia.
2. Subí el contenido de esta carpeta. Desde una terminal abierta en esta carpeta:

   ```bash
   git init -b main
   git add .
   git commit -m "Primera versión del sitio"
   git remote add origin https://github.com/cristhian-pettico/cristhian-pettico.github.io.git
   git push -u origin main
   ```

   Si preferís no usar la terminal, podés hacerlo con GitHub Desktop: *File → Add local repository*, elegís esta carpeta y después *Publish repository* (dejá marcado *Keep this code private*).

   Mientras el repositorio sea privado, la acción de publicación se saltea sola: tu código queda guardado y nadie ve el sitio.
3. Para ver cómo queda mientras tanto, usá `quarto preview` en tu computadora (ver más abajo).

## Publicarlo cuando esté listo

1. En el repositorio: **Settings → General → Danger Zone → Change repository visibility → Public**.
2. **Settings → Pages → Source: GitHub Actions**.
3. **Actions → Publicar sitio → Run workflow**. En uno o dos minutos queda online. Después, cada cambio que subas a `main` se publica solo.

Tu repositorio anterior, `crismp-website`, publica una página vieja en `cristhian-pettico.github.io/crismp-website/`. Cuando el sitio nuevo esté online, conviene archivarlo o borrarlo desde su *Settings*.

## Verlo en tu computadora mientras editás

1. Instalá Quarto desde <https://quarto.org/docs/get-started/>.
2. Abrí una terminal en esta carpeta y corré:

   ```bash
   quarto preview
   ```

   Se abre el sitio en el navegador y se actualiza cada vez que guardás un archivo.

## Cómo está organizado

| Qué | Dónde |
|---|---|
| Páginas en inglés | `index.qmd`, `research.qmd`, `resume.qmd`, `projects/` |
| Las mismas páginas en español | `es/` (mismos nombres de archivo) |
| Menú, pie de página y configuración | `_quarto.yml` |
| Colores y tipografías | `styles/theme.scss` |
| Imágenes | `assets/img/` |
| CV en PDF (uno por idioma) | `cv/Cristhian-Pettico-Resume.qmd` (inglés) y `cv/Cristhian-Pettico-CV.qmd` (español); al publicar se generan los PDF |
| Resultados guardados del código | `_freeze/` (no lo borres) |

Cada página existe dos veces, una por idioma, con el mismo nombre de archivo. Así funciona el botón **Español / English** del menú: lleva a la misma página en el otro idioma.

## Agregar un proyecto nuevo

1. Copiá una carpeta de `projects/` (por ejemplo `projects/retail-prices/`) con un nombre nuevo, y hacé lo mismo dentro de `es/projects/`. Usá el mismo nombre en las dos.
2. Editá el encabezado de cada `index.qmd`: `title`, `description`, `date`, `image` y `categories`.
3. En `categories` poné **una** de estas tres, escrita exactamente así, porque define en qué sección de la página de proyectos aparece:
   - Inglés: `Data analysis`, `Artificial intelligence` o `Computer vision`.
   - Español: `Análisis de datos`, `Inteligencia artificial` o `Visión por computadora`.
4. Escribí el contenido. La página de proyectos se actualiza sola.

Para sumar una categoría nueva, agregá una sección más en `projects/index.qmd` y `es/projects/index.qmd` copiando una de las existentes.

También podés publicar un notebook directamente: copiá el `.ipynb` dentro de la carpeta del proyecto y Quarto lo convierte en página con sus gráficos.

**Si la página tiene código que se ejecuta** (como `projects/ai-jobs-market/`), corré `quarto render` en tu computadora antes de subir los cambios. Eso actualiza `_freeze/`, que es lo que GitHub usa para publicar sin tener que instalar Python. Para esto necesitás Python con `pandas`, `matplotlib` y `jupyter`.

## Cambiar la portada

En `index.qmd` y `es/index.qmd`, la lista `listing → contents` define los tres proyectos destacados de la portada.

## Actualizar el CV

Hay un solo CV por idioma: `cv/Cristhian-Pettico-Resume.qmd` (inglés) y `cv/Cristhian-Pettico-CV.qmd` (español). Son texto con formato simple y al publicar se convierten en PDF. El diseño de los PDF está en `cv/_cv-style.typ`. La página web es `resume.qmd` (y `es/resume.qmd`). Si cambiás algo en el banco de CV de tu app, actualizalo también acá.

## Subir cambios después de editar

Cada vez que cambies algo, desde la terminal en esta carpeta:

```bash
git add -A
git commit -m "Describí el cambio"
git push
```
