# CASAIDEAS AYACUCHO

Tienda académica independiente de papelería y accesorios de escritorio. El catálogo está en español de Perú, los precios están en soles y el pago de prueba registra un pedido sin efectuar cargos.

## Desarrollo local

Con Node.js 22:

```sh
npm ci
npm run db:migrate
npx wrangler d1 execute DB --local --file=seed-ayacucho.sql
node scripts/upload-catalog-images.mjs --local
npm run dev
```

Cloudflare Workers sirve la tienda y su API. D1 guarda catálogo, existencias y pedidos. R2 guarda las imágenes y los archivos privados. Las imágenes del catálogo inicial están en `catalog-images/`.

## Despliegue automático

Configura **Workers Builds** para seguir `main`. Usa `npm run check && npm test && npm run build` como comando de compilación y `npm run deploy:ci` como comando de despliegue. Las migraciones D1 pendientes se aplican durante el despliegue.

Crea el secreto `ADMIN_SETUP_CODE` en el Worker para proteger el alta inicial. Abre `/admin/setup` e introduce ese código y una contraseña propia. Retira el código cuando termines. Guarda cualquier credencial de producción en Cloudflare.
