# ZSky AI sponsor banner

A wide, short, clickable sponsor banner for Minecraft mod descriptions on Modrinth and CurseForge.

**Click target (exact, do not alter):** `https://zsky.ai/?ref=3D7056AD26E9`

## Files

| File | Purpose |
|---|---|
| `banner.png` | The image to embed. 2400×300 px (8:1), rendered at 2× for crisp text. |
| `design/banner.html` | Editable HTML/SVG design source. Deterministic — no generative AI output. |
| `snippets/modrinth.md` | Ready-to-paste Modrinth Markdown. |
| `snippets/curseforge.html` | Ready-to-paste CurseForge description HTML (`descriptionType: 1`). |
| `scripts/render.sh` | Regenerates `banner.png` from `design/banner.html` with headless Chrome. |
| `index.html` | GitHub Pages preview: the banner as a standalone clickable page. |

## Embedding

Image host is `raw.githubusercontent.com` — public repo, `content-type: image/png`, `access-control-allow-origin: *`, 5-minute cache.

**Modrinth** (Markdown, GFM — `[![alt](src)](href)` is supported):

```markdown
[![ZSky AI — free AI images and video, no card, no ads, no generation limits](https://raw.githubusercontent.com/FrameFlags/zsky-ad-banner/main/banner.png)](https://zsky.ai/?ref=3D7056AD26E9)
```

**CurseForge** (HTML, saved with `descriptionType: 1`):

```html
<p><a href="https://zsky.ai/?ref=3D7056AD26E9" rel="nofollow"><img src="https://raw.githubusercontent.com/FrameFlags/zsky-ad-banner/main/banner.png" alt="ZSky AI — free AI images and video, no card, no ads, no generation limits" width="800" /></a></p>
```

## Placement rules (important)

- **CurseForge:** moderation policy requires affiliate/promotional banners at the **bottom of the page, after the project description**, at a reasonable size. Do not put this at the top. If external images are stripped, upload the PNG to the project's Images tab and swap only the `src` to the `media.forgecdn.net` URL; keep the link wrapper and the exact `?ref=`.
- **Modrinth:** content rules require a plain-text version of descriptions and meaningful alt text. Keep a short plain-text claim elsewhere in the description (the snippet file has a fallback line). Modrinth forces `rel="noopener nofollow ugc"` on links, which does not affect the `?ref=` value.
- Never use generative-AI-derived imagery in Modrinth project images — this banner is rendered from HTML/SVG on purpose.

## Claims used

Only claims verified on zsky.ai: free AI images (~2s, up to 4K) and video (~30s, 1080p with synced audio); free forever tier; no credit card; no ads; no generation limits; commercial use included; Pro $19/mo. The referral incentive (50% off first month for a friend, free Pro month for the referrer) is deliberately **not** on the banner — the destination page states it.

## Verify after any edit

1. Public project page shows the image (not a broken-image icon).
2. Clicking the banner lands on `https://zsky.ai/?ref=3D7056AD26E9` byte-for-byte.
3. Alt text is present; a plain-text claim remains on Modrinth.
4. On CurseForge, the banner is the last block of the description.

## Regenerate

```bash
bash scripts/render.sh
```

Requires Google Chrome on macOS at `/Applications/Google Chrome.app/Contents/MacOS/Google Chrome`.

## Security

Never put API tokens in this repository. It is public.
