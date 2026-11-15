INSERT INTO blog_posts (
  slug, title, excerpt, content, cover_image_url,
  tags, meta_title, meta_description, is_published, published_at
)
VALUES (
  'aluminium-sheet-metal-fabrication-melbourne',
  'Aluminium Sheet Metal Fabrication Melbourne: Laser Cut, Bent and Powder Coated',
  'When Melbourne buyers should specify aluminium instead of steel — alloys, laser cutting, press brake radii, powder coating and what to send for a 24-hour quote from Moorabbin.',
  $post$Aluminium sheet metal fabrication in Melbourne is the right call when weight, corrosion or a non-magnetic enclosure matters. Orion Metal Industries fabricates aluminium at 1A Bibby Ct, Moorabbin — laser cutting, bending, welding and in-house powder coating.

![Aluminium fabrication](/images/blog/aluminium-sheet-metal-fabrication.webp)

Send alloy, thickness, DXF/DWG/STEP/PDF and colour code for a quote within 24 hours. [Contact](/contact).

![Laser cut aluminium](/images/blog/aluminium-laser-cut-parts.jpg)

![Powder coated aluminium enclosure](/images/blog/aluminium-enclosure-powder-coat.jpg)$post$,
  '/images/blog/aluminium-sheet-metal-fabrication.webp',
  ARRAY['aluminium sheet metal fabrication Melbourne','aluminium fabrication Moorabbin','laser cut aluminium Melbourne'],
  'Aluminium Sheet Metal Fabrication Melbourne | Moorabbin',
  'Aluminium sheet metal fabrication in Moorabbin, south-east Melbourne — laser cutting, bending and powder coating for enclosures, covers and brackets. Quotes within 24 hours.',
  TRUE,
  '2026-11-16T00:00:00.000Z'
)
ON CONFLICT (slug) DO UPDATE SET
  title=EXCLUDED.title, excerpt=EXCLUDED.excerpt, content=EXCLUDED.content,
  cover_image_url=EXCLUDED.cover_image_url, tags=EXCLUDED.tags,
  meta_title=EXCLUDED.meta_title, meta_description=EXCLUDED.meta_description,
  is_published=EXCLUDED.is_published, published_at=EXCLUDED.published_at;
