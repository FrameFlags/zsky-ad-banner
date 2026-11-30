# ZSky AI Pro sponsor banner

A wide, short, clickable sponsor banner for Minecraft mod descriptions on Modrinth and CurseForge. It sells ZSky AI Pro at $19/mo with the benefits readers care about: unlimited video and requests, no credits that run out, no slow mode, no watermark, and 50% off the first month through the referral link.

**Click target (exact, do not alter):** `https://zsky.ai/?ref=3D7056AD26E9`

The referral terms live on the destination page: a friend gets 50% off their first Pro/Max month, and the referrer gets one free Pro month per referred subscriber after a 14-day hold. Do not put "free month" on the banner — that is the referrer's reward, not a reader-facing claim.

## Files

| File | Purpose |
|---|---|
| `banner.png` | Current Pro banner to embed. 2400×300 px (8:1), rendered at 2× for crisp text. |
| `banner-free.png` | Earlier free-tier variant, kept for reference. |
| `design/banner-pro.html` | Editable HTML/SVG source for the current banner. |
| `design/banner.html` | Source for `banner-free.png`. |
| `snippets/modrinth.md` | Ready-to-paste Modrinth Markdown. |
| `snippets/curseforge.html` | Ready-to-paste CurseForge description HTML (`descriptionType: 1`). |
| `scripts/render.sh` | Regenerates the PNG from a design source with headless Chrome. |
| `index.html` | GitHub Pages preview: the banner as a standalone clickable page. |

## Embedding

Image host is `raw.githubusercontent.com` — public repo, `content-type: image/png`, `access-control-allow-origin: *`, 5-minute cache.

**Modrinth** (GFM — `[![alt](src)](href)` is supported):

```markdown
[![ZSky AI Pro — unlimited video and requests, no credits, no slow mode, no watermark, $19/mo, 50% off first month](https://raw.githubusercontent.com/FrameFlags/zsky-ad-banner/refs/heads/main/banner.png)](https://zsky.ai/?ref=3D7056AD26E9)
```

**CurseForge** (HTML, saved with `descriptionType: 1`):

```html
<p><a href="https://zsky.ai/?ref=3D7056AD26E9" rel="nofollow"><img src="https://raw.githubusercontent.com/FrameFlags/zsky-ad-banner/refs/heads/main/banner.png" alt="ZSky AI Pro — unlimited video and requests, no credits, no slow mode, no watermark, $19/mo, 50% off first month" width="800" /></a></p>
```

## Placement rules (important)

- **CurseForge:** moderation policy requires affiliate/promotional banners at the **bottom of the page, after the project description**, at a reasonable size. Do not put this at the top. If external images are stripped, upload the PNG to the project's Images tab and swap only the `src` to the `media.forgecdn.net` URL; keep the link wrapper and the exact `?ref=`.
- **Modrinth:** content rules require a plain-text version of descriptions and meaningful alt text. Keep a short plain-text claim alongside the image (see `snippets/modrinth.md`).
- Never use generative-AI-derived imagery in Modrinth project images — this banner is rendered from HTML/SVG on purpose.

## Claims used (verified on zsky.ai)

- Pro **$19/mo**; yearly billing saves **20%**.
- Unlimited generation, no credits, nothing expires; instant renders / no slow mode.
- 1080p video with synced audio up to 10 seconds; 1080p images.
- No "Made with zsky.ai" mark on Pro; work never used to train AI; unlimited OpenAI-powered chat and storage while subscribed; priority support.
- Referral: 50% off the **first** Pro/Max month for a reader joining through this link.

Not on the banner: "4K/30s" (Max, $99/mo), "free Pro month" (referrer reward after a 14-day hold), "no signup", "unlimited storage forever".

## Verify after any edit

1. Public project page shows the image (not a broken-image icon), with no horizontal overflow on mobile.
2. Clicking the banner lands on `https://zsky.ai/?ref=3D7056AD26E9` byte-for-byte.
3. Alt text is present; a plain-text claim remains on Modrinth.
4. On CurseForge, the banner is the last block of the description.

## Regenerate

```bash
bash scripts/render.sh                            # current Pro banner -> banner.png
bash scripts/render.sh design/banner.html free.png # older free-tier variant
```

Requires Google Chrome on macOS at `/Applications/Google Chrome.app/Contents/MacOS/Google Chrome`.

## Security

Never put API tokens in this repository. It is public.
