INSERT INTO blog_posts (
  slug, title, excerpt, content, cover_image_url,
  tags, meta_title, meta_description, is_published, published_at
)
VALUES (
  '24-hour-sheet-metal-quote-melbourne',
  'How to Get a 24-Hour Sheet Metal Quote in Melbourne (What to Send)',
  'The drawing, material, thickness, quantity and finish details Moorabbin fabricators need to quote laser cutting, bending, enclosures and powder coating within 24 hours.',
  $post$A 24-hour sheet metal quote in Melbourne needs a complete brief: DXF/DWG/STEP/PDF, material, thickness, quantity, finish and delivery suburb.

Orion Metal Industries — 1A Bibby Ct, Moorabbin VIC 3189. [Contact](/contact).

![Drawings](/images/blog/sheet-metal-drawings-dxf-quote.jpg)
![Laser cut batch](/images/blog/laser-cut-sheet-metal-batch.jpg)
![Workshop](/images/blog/fabrication-quote-workshop.jpg)$post$,
  '/images/blog/sheet-metal-drawings-dxf-quote.jpg',
  ARRAY['24 hour sheet metal quote Melbourne','sheet metal quote Moorabbin','DXF quote laser cutting'],
  '24-Hour Sheet Metal Quote Melbourne | What to Send | Moorabbin',
  'Get a sheet metal quote in 24 hours from Moorabbin — what files, material, thickness and powder coat details to send for laser cutting, bending and enclosures in Melbourne.',
  TRUE,
  '2026-11-16T00:00:00.000Z'
)
ON CONFLICT (slug) DO UPDATE SET
  title=EXCLUDED.title, excerpt=EXCLUDED.excerpt, content=EXCLUDED.content,
  cover_image_url=EXCLUDED.cover_image_url, tags=EXCLUDED.tags,
  meta_title=EXCLUDED.meta_title, meta_description=EXCLUDED.meta_description,
  is_published=EXCLUDED.is_published, published_at=EXCLUDED.published_at;
