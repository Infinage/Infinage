---
name: go-web-init
description: "Initialise, build and maintain Go web applications using the user's preferred lightweight stack: Go stdlib, html/template, server-rendered HTML fragments, vanilla JavaScript with web components, raw CSS, local browser assets, Make and Air. Use whenever the user wants to scaffold, start, extend or fix a Go web app or web UI, mentions server-rendered fragments or hypermedia-style updates with Go, or asks for a small server-rendered Go project, even if they don't name this skill."
---

# Go Web Projects

Create and maintain small, conventional Go web applications using the user's preferred setup. Inspect the target directory first. Do not overwrite existing files without approval.

## Conventions (read before implementing)

- Go code: `references/go-conventions.md`
- HTML templates: `references/html-conventions.md`
- Vanilla JavaScript, web components and raw CSS: `references/js-css-conventions.md`

General engineering rules (dependencies, testing, planning) come from the project's AGENTS.md and are not repeated here.

## Before Creating Files

Clarify only what is needed:

- Project name and module path.
- Web application or service with a web UI.
- Required Go version and database needs.
- Whether authentication or other infrastructure is required now.

Do not add infrastructure or features speculatively.

## Dependencies

- Default to zero third-party Go dependencies: `net/http` (Go 1.22+ `ServeMux`) and `html/template` are enough.
- No frontend framework, no bundler, no CDN. Hand-written JavaScript and raw CSS served from local assets.
- Add dependencies only when the project demands something the stdlib cannot do, and get approval first.

## Preferred Layout

Use this as a starting point, not mandatory architecture:

```text
project/
├── assets/
│   ├── css/
│   │   └── index.css
│   ├── html/
│   │   └── index.html
│   └── js/
│       └── main.js
├── go.mod
├── main.go
├── Makefile
└── .air.toml
```

- Keep browser-facing assets, including HTML templates, under `assets/`.
- Keep templates in separate files under `assets/html/`.
- Use Go's `html/template` for HTML rendering. Server-rendered HTML fragments take priority over building HTML in JavaScript.
- Embed assets with `//go:embed` so the built binary serves everything locally.
- Add directories and packages only when responsibilities justify them.
- Ensure the application serves the local assets correctly.

## Frontend Assets

- JavaScript: plain ES modules under `assets/js/`, entry point `main.js`. No build step. Fetch Go-rendered fragments and swap them into the DOM; use web components for reusable, interactive UI.
- CSS: hand-written raw CSS under `assets/css/`, entry point `index.css`. Design tokens as CSS custom properties. No Tailwind, no preprocessor.
- Everything is a source file — there is no frontend build step to run.

## Makefile

```makefile
dev:
	@air

build:
	@go build -o bin/app .

test:
	@go test ./...

.PHONY: dev build test
```

Create `.air.toml`:

```toml
root = "."
tmp_dir = "tmp"

[build]
  cmd = "go build -o ./tmp/main ."
  bin = "./tmp/main"
  include_ext = ["go", "html"]
  exclude_dir = ["tmp"]
  delay = 200

[log]
  time = false
```

- `air` is a development tool installed separately.
- `assets/css/index.css` and `assets/js/main.js` are sources, not build outputs.

## Completion Checklist

1. Verify the Go module and entry point.
2. Verify templates render and fragments are served; verify the JavaScript wiring for fragment swapping.
3. Verify local JS and CSS assets are present and served.
4. Verify `air` builds and runs the application.
5. Run `djlint` on modified templates: `djlint <templates> --configuration ~/.djlintrc`
   (the config is NOT auto-loaded from `~`), then `--reformat --configuration ~/.djlintrc`
   and diff/review the result (see the HTML reference).
6. Run `go fmt` and `go test ./...`.
7. Explain required tools, generated files and startup steps.

Do not claim setup works unless the relevant checks ran.
