import { spawnSync } from 'node:child_process';
import { readdirSync } from 'node:fs';
import { join } from 'node:path';

const target = process.argv[2];
if (target !== '--local' && target !== '--remote') {
  throw new Error('Indica --local o --remote para cargar el catálogo.');
}

const root = new URL('../', import.meta.url);
const imageDirectory = new URL('catalog-images/', root);
for (const file of readdirSync(imageDirectory).filter((name) => name.endsWith('.jpg'))) {
  const upload = spawnSync(process.execPath, [
    'node_modules/wrangler/bin/wrangler.js', 'r2', 'object', 'put',
    `casaideas-ayacucho-images/catalogo/${file}`, '--file', join('catalog-images', file),
    '--content-type', 'image/jpeg', target,
  ], { cwd: root, stdio: 'inherit' });
  if (upload.error) throw upload.error;
  if (upload.status !== 0) process.exit(upload.status ?? 1);
}
