# Calendario de Adviento

- Fotos: `fotos/01.jpg` … `fotos/24.jpg` (cuadradas quedan mejor; se recortan al centro).
- Dedicatorias y firma: bloque `CONFIG` al principio del `<script>` en `index.html`.
- Modo prueba (todo desbloqueado): abre la web con `#preview` al final de la URL.
- Deploy: `docker compose up -d --build` → puerto 8090.
- Música opcional: pon un `musica.mp3` en la raíz y aparecerá el botón ♪ (arranca al abrir el regalo).
- `CONFIG.desde` (p. ej. `"2021-06-12"`): si lo rellenas, la intro cuenta los días que lleváis juntos.
- Doble toque en el botón 🎁 vuelve a mostrar el final del día 24 (una vez abierto).
- Sorpresas que no son imagen: `CONFIG.especiales` (vídeo en `videos/NN.mp4`, "vale por…" o texto). Ver ejemplos comentados en el propio bloque.
