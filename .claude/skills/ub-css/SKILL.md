---
name: ub-css
description: >
  Plain CSS and Vue/Nuxt style blocks best practices. Use when writing CSS,
  working with design tokens, cascade layers, container queries, or
  Vue scoped styles. Auto-activates on .css files or <style> blocks in .vue files.
allowed-tools: Read, Bash, Grep, Glob
---

# ub-css — CSS Best Practices

## Design Tokens First

```css
/* Always define tokens before using values */
:root {
  --color-primary: #2563eb;
  --color-surface: #ffffff;
  --color-text: #0f172a;

  --space-sm: 0.5rem;
  --space-md: 1rem;
  --space-lg: 2rem;

  --radius-sm: 0.25rem;
  --radius-md: 0.5rem;

  --font-sans: "Inter", system-ui, sans-serif;
}
```

## Cascade Layers (Required in New Projects)

```css
/* Declare layer order at the top of your root stylesheet */
@layer reset, base, tokens, components, utilities;

@layer reset {
  *, *::before, *::after { box-sizing: border-box; margin: 0; }
}

@layer components {
  .card { padding: var(--space-md); border-radius: var(--radius-md); }
}
```

## Vue Scoped Styles

```vue
<style scoped>
/* Scoped = styles only apply to this component */
.button {
  background-color: var(--color-primary);
  padding: var(--space-sm) var(--space-md);
}

/* Use :deep() to target child components */
.wrapper :deep(.child-element) {
  color: var(--color-text);
}
</style>
```

## Progressive Enhancement

- Start with sensible defaults that work without JS
- Use `@supports` for newer features with fallbacks
- Use `clamp()` for fluid typography: `font-size: clamp(1rem, 2.5vw, 1.5rem)`
- Prefer `gap` over margin hacks for spacing in flex/grid

## Rules

- Never use magic pixel values — use tokens or relative units
- Avoid `!important` — fix specificity instead
- No inline styles in HTML/templates except for truly dynamic values
- Always test dark mode if `prefers-color-scheme` is supported
