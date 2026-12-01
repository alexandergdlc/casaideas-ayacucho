-- Ampliación inicial. Los precios son referenciales y la disponibilidad queda por confirmar.

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes, public_id)
VALUES ('catalogo/regla-transparente.jpg', 'regla-transparente.jpg', 'image/jpeg', 73252, 'med_' || lower(hex(randomblob(5))));

INSERT INTO products (name, slug, description, price_cents, currency, stock, active, image_key, public_id)
SELECT 'Regla transparente en centímetros', 'regla-transparente', 'Regla transparente con marcas en centímetros para medir y trazar sobre papel. Su cuerpo permite ver las líneas y anotaciones debajo.

Precio referencial. Disponibilidad por confirmar.

Foto de [Douglas Perkins, Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Ruler_on_table.jpg) · [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). Imagen redimensionada para el catálogo.', 490, 'pen', 0, 1, 'catalogo/regla-transparente.jpg', 'prod_' || lower(hex(randomblob(5)))
WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='regla-transparente');

INSERT OR IGNORE INTO product_categories (product_id, category_id)
SELECT p.id, c.id FROM products p CROSS JOIN categories c
WHERE p.slug='regla-transparente' AND p.image_key='catalogo/regla-transparente.jpg' AND c.slug='accesorios';

INSERT INTO product_images (product_id, image_key, position, alt, public_id)
SELECT p.id, 'catalogo/regla-transparente.jpg', 0, 'Regla transparente en centímetros', 'pimg_' || lower(hex(randomblob(5))) FROM products p
WHERE p.slug='regla-transparente' AND p.image_key='catalogo/regla-transparente.jpg'
AND NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id=p.id AND i.image_key='catalogo/regla-transparente.jpg');

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes, public_id)
VALUES ('catalogo/tajador-manual.jpg', 'tajador-manual.jpg', 'image/jpeg', 78733, 'med_' || lower(hex(randomblob(5))));

INSERT INTO products (name, slug, description, price_cents, currency, stock, active, image_key, public_id)
SELECT 'Tajador manual para lápiz', 'tajador-manual', 'Sacapuntas manual de un orificio para lápices de grafito. Por su tamaño compacto cabe en un estuche o en el cajón del escritorio.

Precio referencial. Disponibilidad por confirmar.

Foto de [Alexander Klink, Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Sharpener_with_Pencil.jpg) · [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/). Imagen redimensionada para el catálogo.', 590, 'pen', 0, 1, 'catalogo/tajador-manual.jpg', 'prod_' || lower(hex(randomblob(5)))
WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='tajador-manual');

INSERT OR IGNORE INTO product_categories (product_id, category_id)
SELECT p.id, c.id FROM products p CROSS JOIN categories c
WHERE p.slug='tajador-manual' AND p.image_key='catalogo/tajador-manual.jpg' AND c.slug='papeleria';

INSERT INTO product_images (product_id, image_key, position, alt, public_id)
SELECT p.id, 'catalogo/tajador-manual.jpg', 0, 'Tajador manual para lápiz', 'pimg_' || lower(hex(randomblob(5))) FROM products p
WHERE p.slug='tajador-manual' AND p.image_key='catalogo/tajador-manual.jpg'
AND NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id=p.id AND i.image_key='catalogo/tajador-manual.jpg');

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes, public_id)
VALUES ('catalogo/grapas-oficina.jpg', 'grapas-oficina.jpg', 'image/jpeg', 69026, 'med_' || lower(hex(randomblob(5))));

INSERT INTO products (name, slug, description, price_cents, currency, stock, active, image_key, public_id)
SELECT 'Grapas metálicas de oficina', 'grapas-oficina', 'Grapas metálicas para sujetar hojas, apuntes y documentos. Consulta el calibre que admite tu engrapadora antes de elegir el repuesto.

Precio referencial. Disponibilidad por confirmar.

Foto de [Evan-Amos, Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Office-staples.jpg) · [dominio público](https://creativecommons.org/publicdomain/mark/1.0/). Imagen redimensionada para el catálogo.', 490, 'pen', 0, 1, 'catalogo/grapas-oficina.jpg', 'prod_' || lower(hex(randomblob(5)))
WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='grapas-oficina');

INSERT OR IGNORE INTO product_categories (product_id, category_id)
SELECT p.id, c.id FROM products p CROSS JOIN categories c
WHERE p.slug='grapas-oficina' AND p.image_key='catalogo/grapas-oficina.jpg' AND c.slug='organizacion';

INSERT INTO product_images (product_id, image_key, position, alt, public_id)
SELECT p.id, 'catalogo/grapas-oficina.jpg', 0, 'Grapas metálicas de oficina', 'pimg_' || lower(hex(randomblob(5))) FROM products p
WHERE p.slug='grapas-oficina' AND p.image_key='catalogo/grapas-oficina.jpg'
AND NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id=p.id AND i.image_key='catalogo/grapas-oficina.jpg');

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes, public_id)
VALUES ('catalogo/engrapadora-swingline.jpg', 'engrapadora-swingline.jpg', 'image/jpeg', 69122, 'med_' || lower(hex(randomblob(5))));

INSERT INTO products (name, slug, description, price_cents, currency, stock, active, image_key, public_id)
SELECT 'Engrapadora de escritorio Swingline', 'engrapadora-swingline', 'Engrapadora manual de base para ordenar documentos y apuntes. Su formato de escritorio permite apoyarla sobre una superficie firme.

Precio referencial. Disponibilidad por confirmar.

Foto de [Evan-Amos, Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Swingline-stapler.jpg) · [dominio público](https://creativecommons.org/publicdomain/mark/1.0/). Imagen redimensionada para el catálogo.', 2990, 'pen', 0, 1, 'catalogo/engrapadora-swingline.jpg', 'prod_' || lower(hex(randomblob(5)))
WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='engrapadora-swingline');

INSERT OR IGNORE INTO product_categories (product_id, category_id)
SELECT p.id, c.id FROM products p CROSS JOIN categories c
WHERE p.slug='engrapadora-swingline' AND p.image_key='catalogo/engrapadora-swingline.jpg' AND c.slug='organizacion';

INSERT INTO product_images (product_id, image_key, position, alt, public_id)
SELECT p.id, 'catalogo/engrapadora-swingline.jpg', 0, 'Engrapadora de escritorio Swingline', 'pimg_' || lower(hex(randomblob(5))) FROM products p
WHERE p.slug='engrapadora-swingline' AND p.image_key='catalogo/engrapadora-swingline.jpg'
AND NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id=p.id AND i.image_key='catalogo/engrapadora-swingline.jpg');
