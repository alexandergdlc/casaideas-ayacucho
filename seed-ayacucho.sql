-- Catálogo inicial de la tienda y modo de pago académico.
INSERT OR IGNORE INTO categories (name, slug) VALUES ('Papelería','papeleria'), ('Organización','organizacion'), ('Accesorios','accesorios');

INSERT OR IGNORE INTO settings (key,value) VALUES ('payment_provider','demo'), ('payment_methods_disabled','stripe,lightning,opennode'), ('email_enabled','0'), ('announcement','Papelería y accesorios de escritorio · Ayacucho, Perú');

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes) VALUES ('catalogo/libreta-botanica.jpg', 'libreta-botanica.jpg', 'image/jpeg', 38195);

INSERT INTO products (name,slug,description,price_cents,stock,currency,image_key) SELECT 'Libreta Botánica A5','libreta-botanica','Tapa dura verde salvia y espiral metálico. Ideal para notas, listas y bocetos.',2490,35,'pen','catalogo/libreta-botanica.jpg' WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='libreta-botanica');

INSERT OR IGNORE INTO product_categories (product_id,category_id) SELECT p.id,c.id FROM products p CROSS JOIN categories c WHERE p.slug='libreta-botanica' AND c.slug='papeleria';

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes) VALUES ('catalogo/lapiceros-gel.jpg', 'lapiceros-gel.jpg', 'image/jpeg', 26440);

INSERT INTO products (name,slug,description,price_cents,stock,currency,image_key) SELECT 'Set de lapiceros de gel','lapiceros-gel','Tres lapiceros de tinta negra y trazo fino para escribir con suavidad.',1490,45,'pen','catalogo/lapiceros-gel.jpg' WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='lapiceros-gel');

INSERT OR IGNORE INTO product_categories (product_id,category_id) SELECT p.id,c.id FROM products p CROSS JOIN categories c WHERE p.slug='lapiceros-gel' AND c.slug='papeleria';

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes) VALUES ('catalogo/portalapices-terracota.jpg', 'portalapices-terracota.jpg', 'image/jpeg', 28310);

INSERT INTO products (name,slug,description,price_cents,stock,currency,image_key) SELECT 'Portalápices Terracota','portalapices-terracota','Pieza de cerámica mate para tener los útiles favoritos siempre a mano.',2990,24,'pen','catalogo/portalapices-terracota.jpg' WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='portalapices-terracota');

INSERT OR IGNORE INTO product_categories (product_id,category_id) SELECT p.id,c.id FROM products p CROSS JOIN categories c WHERE p.slug='portalapices-terracota' AND c.slug='organizacion';

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes) VALUES ('catalogo/organizador-bambu.jpg', 'organizador-bambu.jpg', 'image/jpeg', 34761);

INSERT INTO products (name,slug,description,price_cents,stock,currency,image_key) SELECT 'Organizador modular de bambú','organizador-bambu','Compartimentos abiertos para ordenar notas, clips y accesorios pequeños.',5490,20,'pen','catalogo/organizador-bambu.jpg' WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='organizador-bambu');

INSERT OR IGNORE INTO product_categories (product_id,category_id) SELECT p.id,c.id FROM products p CROSS JOIN categories c WHERE p.slug='organizador-bambu' AND c.slug='organizacion';

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes) VALUES ('catalogo/tapete-oliva.jpg', 'tapete-oliva.jpg', 'image/jpeg', 50877);

INSERT INTO products (name,slug,description,price_cents,stock,currency,image_key) SELECT 'Tapete de escritorio Oliva','tapete-oliva','Superficie textil suave para el teclado y el ratón. Protege la mesa en el uso diario.',3990,28,'pen','catalogo/tapete-oliva.jpg' WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='tapete-oliva');

INSERT OR IGNORE INTO product_categories (product_id,category_id) SELECT p.id,c.id FROM products p CROSS JOIN categories c WHERE p.slug='tapete-oliva' AND c.slug='accesorios';

INSERT OR IGNORE INTO media (image_key, original_name, mime_type, size_bytes) VALUES ('catalogo/soporte-lila.jpg', 'soporte-lila.jpg', 'image/jpeg', 26756);

INSERT INTO products (name,slug,description,price_cents,stock,currency,image_key) SELECT 'Soporte plegable Lila','soporte-lila','Soporte de aluminio ligero que eleva la pantalla y se guarda plano.',7490,16,'pen','catalogo/soporte-lila.jpg' WHERE NOT EXISTS (SELECT 1 FROM products WHERE slug='soporte-lila');

INSERT OR IGNORE INTO product_categories (product_id,category_id) SELECT p.id,c.id FROM products p CROSS JOIN categories c WHERE p.slug='soporte-lila' AND c.slug='accesorios';
