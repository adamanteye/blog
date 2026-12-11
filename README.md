# Adamanteye's Blog

A simple static blog framework built with Typst and Make.

It turns files in `src/` into HTML pages in `build/`.
Each post is plain text with small metadata files.

## Build

```bash
make build
```

## Writing a post or slide

```bash
make TITLE=your-title post
make TITLE=your-title slide
```

## Production build

```bash
make -j$(nproc) MINIFY=y full
```

## Build PDF

```bash
make build/2026/10/29-amd-mi100-cu/index.pdf
```

Or

```bash
make pdf
```
