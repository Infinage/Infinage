# Vanilla JavaScript and CSS Conventions

## Dependencies

- Default to **zero dependencies**. Go stdlib (`net/http`, `html/template`) plus hand-written JavaScript and CSS cover the stack.
- Add a third-party Go module only when the project genuinely demands it, and get approval first. Same for frontend libraries.
- No bundler, no package manager, no CDN at runtime. Everything under `assets/` is served locally.

## Server-Rendered Fragments First

- Go templates are the single source of HTML. Server renders both full pages and HTML fragments.
- JavaScript fetches fragment endpoints and swaps the response into the DOM. Do not build HTML strings in JavaScript when a Go template fragment can do the job.
- Swap with `replaceWith()`, `innerHTML`, or `insertAdjacentHTML()` on a targeted container.
- Handlers decide page vs fragment (dedicated fragment routes, or a query parameter / header on the same handler). Keep the choice consistent within a project.
- Never interpolate untrusted data into `innerHTML` from the client side; server-rendered fragments are already escaped by `html/template`. Use `textContent` for client-side-only text.
- Use event delegation on `document` or stable containers for content inserted at runtime.

## JavaScript

- Plain ES modules: `<script type="module" src="/assets/js/main.js"></script>`. No build step.
- Keep entry point `assets/js/main.js`; split additional modules under `assets/js/` when warranted.
- Write modern, idiomatic browser JavaScript: `const`/`let`, arrow functions, `async`/`await`, `fetch`.
- Prefer native browser capabilities (forms, dialogs, `<details>`, validation) before writing JavaScript.
- Keep components small: one custom element or module per concern.

## Web Components

- Use custom elements (`customElements.define`) for reusable, interactive UI so behaviour and styles stay attached to the component.
- Define custom elements once at startup and let the server render their markup inside fragments — the element upgrades itself wherever it appears.
- Styling and scoping, in order of preference:
  1. **Light DOM + scoped class naming** (element-prefixed, e.g. `.c-todo__title`) — simplest, works naturally with server-rendered fragments. Default to this.
  2. **Shadow DOM** only when true encapsulation is required (e.g. reusable widgets embedded in arbitrary pages). If the markup must come from the server, use Declarative Shadow DOM so Go-rendered fragments still work.
- Do not duplicate styles between light DOM and shadow DOM for the same component.

## Raw CSS

- No Tailwind, no preprocessor, no PostCSS. Hand-written CSS only.
- Entry point `assets/css/index.css`, linked from the page template. It is a source file, not a build output.
- Split larger projects into partials under `assets/css/` (e.g. `base.css`, `layout.css`, per-component files) linked via `@import` in `index.css` or additional `<link>` tags.
- Define design tokens (colours, spacing, typography, radii) as CSS custom properties in `:root`.
- Name component classes after their web component or section and scope them to the component (`.c-*` prefix for reusable components; plain section names for page-specific styles).
- Prefer semantic class names over utility soup; a component owns its own styles.
- Keep indentation at two spaces and lines within 80 characters, matching the HTML rules.
