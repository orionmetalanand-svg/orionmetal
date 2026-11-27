-- Safe to re-run: ON CONFLICT (slug) DO UPDATE.

INSERT INTO blog_posts (
  slug, title, excerpt, content, cover_image_url,
  tags, meta_title, meta_description, is_published, published_at
)
VALUES (
  'sheet-metal-workshop-melbourne',
  'Sheet Metal Workshop Melbourne: Moorabbin Laser, Brake and Coat',
  'A south-east Melbourne sheet metal workshop at 1A Bibby Ct, Moorabbin — CNC laser cutting, press brake, welding and in-house powder coating for commercial batches.',
  $post$A **sheet metal workshop in Melbourne** is where drawings become parts. Orion Metal Industries is that workshop at **1A Bibby Ct, Moorabbin VIC 3189**.

![Sheet metal workshop interior — Moorabbin Melbourne](/images/blog/sheet-metal-workshop-interior-melbourne.jpg)

## What is on the floor

- CNC fibre laser
- Press brake — [bending and pressing](/blog/sheet-metal-bending-pressing-melbourne-moorabbin)
- Weld and assembly
- Powder coating booth — [in-house coating](/blog/powder-coating-melbourne-moorabbin)

![CNC fibre laser cutting steel sheet in the Moorabbin workshop](/images/blog/cnc-fibre-laser-cutting-steel.jpg)

Typical work: [custom enclosures](/blog/custom-sheet-metal-enclosures-melbourne), brackets, panels, kiosk housings and coated covers for Moorabbin, Cheltenham, Braeside, Clayton, Dandenong and Keysborough.

![Powder coating booth for fabricated metal parts](/images/blog/powder-coating-booth-metal-parts.jpg)

[quote-cta]

Send DXF, DWG, STEP or PDF. [What to send](/blog/24-hour-sheet-metal-quote-melbourne). [Contact](/contact).

**Orion Metal Industries Pty Ltd · 1A Bibby Ct, Moorabbin VIC 3189**
Phone: [0402 208 011](tel:+61402208011)$post$,
  '/images/blog/sheet-metal-workshop-interior-melbourne.jpg',
  ARRAY['sheet metal workshop Melbourne','Melbourne sheet metal workshop','fabrication workshop Moorabbin','sheet metal shop Melbourne'],
  'Sheet Metal Workshop Melbourne | Moorabbin Fabrication',
  'Sheet metal workshop in Moorabbin, Melbourne — CNC laser cutting, press brake bending, welding and in-house powder coating. Visit 1A Bibby Ct. Quotes within 24 hours.',
  TRUE,
  '2026-11-27T02:00:00.000Z'
)
ON CONFLICT (slug) DO UPDATE SET
  title=EXCLUDED.title, excerpt=EXCLUDED.excerpt, content=EXCLUDED.content,
  cover_image_url=EXCLUDED.cover_image_url, tags=EXCLUDED.tags,
  meta_title=EXCLUDED.meta_title, meta_description=EXCLUDED.meta_description,
  is_published=EXCLUDED.is_published, published_at=EXCLUDED.published_at;
