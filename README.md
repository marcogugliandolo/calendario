# Calendario de Adviento

- Fotos: `fotos/01.jpg` … `fotos/24.jpg` (cuadradas quedan mejor; se recortan al centro).
- Dedicatorias y firma: bloque `CONFIG` al principio del `<script>` en `index.html`.
- Deploy: `docker compose up -d --build` → puerto 8090.
- Música opcional: pon un `musica.mp3` en la raíz y aparecerá el botón ♪ (arranca al abrir el regalo).
- `CONFIG.desde` (p. ej. `"2021-06-12"`): si lo rellenas, la intro cuenta los días que lleváis juntos.
- Doble toque en el botón 🎁 vuelve a mostrar el final del día 24 (una vez abierto).
- Sorpresas que no son imagen: `CONFIG.especiales` (vídeo en `videos/NN.mp4`, "vale por…" o texto). Ver ejemplos comentados en el propio bloque.

## Bloqueo por fecha (a prueba de cambiar la hora del móvil)
- La fecha la da el servidor (`/hoy`, zona Europe/Madrid). Cambiar la fecha del móvil no abre nada.
- `fotos/NN.*`, `dias/NN.json` y `videos/NN.*` devuelven 403 hasta el día NN de diciembre (lo hace nginx).
- Textos de cada día: `dias/NN.json` → `{"texto": "...", "especial": {...}}`. La carta final va en `dias/24.json` → `"carta"`.
- Modo prueba: pon `PREVIEW_KEY` en el stack y entra una vez con `/?clave=TU_CLAVE`. Para salir: `/?clave=`.
- Vales: en `dias/NN.json` → `"vale": {"texto": "una cena donde tú elijas", "nota": "sin fecha de caducidad"}` (opcional `"titulo"`, por defecto «vale por»). Ella lo canjea desde la polaroid o desde el botón «vales».
- Acertijo para abrir cada puerta: `dias/NN.json` → `"acertijo": {"pregunta": "...", "respuestas": ["café","cafe"], "pista": "..."}`. Acepta mayúsculas, tildes y plurales. Tras 3 fallos aparece «me rindo».
- Laberinto en vez de acertijo: `dias/NN.json` → `"laberinto": {"titulo": "...", "texto": "...", "meta": "🌊", "columnas": 8, "filas": 10}`. Se recorre arrastrando el dedo; a los 45 s aparece «me rindo».
- Rasca y gana: `dias/NN.json` → `"rasca": {"titulo": "...", "texto": "..."}`. La foto del día sale tapada y se descubre con el dedo; al 55 % se abre sola.
- Puzle con la foto del día: `dias/NN.json` → `"puzle": {"titulo": "...", "texto": "...", "piezas": 3}`. Se tocan dos piezas para intercambiarlas; a los 12 s aparece «ver la foto» y al minuto «me rindo».
- Atrapa corazones: `dias/NN.json` → `"corazones": {"titulo": "...", "texto": "...", "objetivo": 10}`. Caen corazones (y a veces el osito, que vale doble); al minuto aparece «me rindo».
- Osito volador: `dias/NN.json` → `"vuelo": {"titulo": "...", "texto": "...", "objetivo": 6}`. Se toca para aletear y pasar entre bastones de caramelo; 3 vidas, y si se pierden se reinicia. A los 75 s aparece «me rindo».
- Gatapulta (Angry Birds con Duki y Pixi): `dias/NN.json` → `"gatapulta": {"titulo": "...", "texto": "...", "objetivo": 3}`. Usa `js/matter.min.js` (Matter.js 0.20, MIT). A los 75 s aparece «me rindo».
- Corta la cuerda (el osito Marco quiere su bombón): `dias/NN.json` → `"cuerda": {"titulo": "...", "texto": "..."}`. 3 niveles: cortar, balanceo con dos cuerdas y burbuja con Duki y Pixi soplando. Corazones opcionales, botón ↻ para repetir nivel, pista tras el primer fallo y «me rindo» a los 100 s.
- Fusión (tipo Suika: corazón → bombón → matcha → ovillo → Pixi → Duki → osito): `"fusion": {"titulo": "...", "texto": "..."}`. Usa Matter.js. Si se desborda, los gatos se comen unos cuantos; «me rindo» a los 120 s.
- Ritmo (Jingle Bells, melodía de dominio público): `"ritmo": {"titulo": "...", "texto": "..."}`. Tres carriles (osito, Pixi, Duki); cada acierto toca su nota. Se gana con el 60 % de las notas; «me rindo» a los 100 s.
- Torre de Lego (tipo Stack): `"torre": {"titulo": "...", "texto": "...", "pisos": 12}`. Las piezas van y vienen; al tocar se sueltan y lo que sobresale se cae. 3 vidas; al terminar se enciende el faro. «me rindo» a los 100 s.
- Lanza besos (tipo Paper Toss): `"besos": {"titulo": "...", "texto": "...", "objetivo": 5}`. Se desliza hacia arriba para lanzar; el viento cambia en cada tiro y desde el 3.er beso el osito se mueve. Pista tras 3 fallos; «me rindo» a los 100 s.
- Flores (tres en raya tipo Candy Crush): `"flores": {"titulo": "...", "texto": "...", "objetivo": 15, "movimientos": 20}`. Se desliza una pieza hacia su vecina; con 4 iguales sale una pieza especial que limpia fila o columna. Si se acaban los movimientos, se repite; «me rindo» a los 120 s.
- Atardecer (rompeladrillos): `"atardecer": {"titulo": "...", "texto": "..."}`. Un corazón hecho de 46 corazones; la tabla del osito se mueve arrastrando y el ovillo se lanza tocando. Algunos corazones sueltan a Pixi (más ovillos) o a Duki (tabla grande). Sin vidas; «me rindo» a los 120 s.
- Saltos (tipo Doodle Jump): `"saltos": {"titulo": "...", "texto": "...", "metros": 80}`. El osito sigue al dedo y rebota de nube en nube hasta la osita. Nubes que se mueven, nubes de lluvia que se deshacen, flotadores que lanzan alto y corazones. Si cae, sigue desde la última nube; «me rindo» a los 120 s.
- Pilla a Duki y Pixi (tipo topos): `"pillar": {"titulo": "...", "texto": "...", "objetivo": 25, "segundos": 40}`. Las caras de verdad de los gatos están en `gato-duki.jpg` y `gato-pixi.jpg`. El osito camarero resta 2 y el bombón dorado suma 3. Si se acaba el tiempo, se repite; «me rindo» a los 120 s.
- Luces (tipo Simon): `"luces": {"titulo": "...", "texto": "...", "rondas": 8}`. Cuatro bolas de Navidad en una sala de espejos infinitos; se encienden en orden y hay que repetirlo. Si falla, se le vuelve a enseñar la ronda; «me rindo» a los 120 s.
- Parejas (memory con nuestras fotos): `"parejas": {"titulo": "...", "texto": "...", "fotos": [1,2,3,5,9,12,14,16]}`. Usa fotos de días anteriores, que ya están abiertos. Sin límite de intentos; «me rindo» a los 120 s.
- Corta las rosas (tipo Fruit Ninja): `"cortar": {"titulo": "...", "texto": "...", "objetivo": 25, "segundos": 40}`. Rosas y corazones +1, bombón +3, cactus −3. Si se acaba el tiempo, se repite; «me rindo» a los 120 s.
- La conga de la boda (tipo Snake): `"conga": {"titulo": "...", "texto": "...", "invitados": 14}`. Se gira deslizando; los bordes conectan con el lado contrario. Si se muerde la cola, pierde ese trozo de conga pero sigue jugando. «me rindo» a los 120 s.
- Burbujas (tipo Bubble Shooter): `"burbujas": {"titulo": "...", "texto": "..."}`. Se arrastra para apuntar y se suelta para disparar. Con 3 iguales explotan y lo que queda colgando cae. Se gana cuando cae el corazón atrapado; las burbujas que se pegan por debajo de la línea desaparecen solas. «me rindo» a los 120 s.
- Bloques (tipo Tetris con bloques de juguete): `"bloques": {"titulo": "...", "texto": "...", "lineas": 6}`. Se desliza a los lados para mover, se toca para girar y se desliza hacia abajo para soltar (en ordenador, flechas y espacio). Se gana al completar `lineas` líneas; si la pila llega arriba se vacía el tablero, pero las líneas hechas se mantienen. «me rindo» a los 120 s.
- Reparto (Papá Noel Duki en trineo): `"reparto": {"titulo": "...", "texto": "...", "regalos": 8}`. Se toca para soltar un regalo desde el trineo y hay que colarlo por las chimeneas (cae con un poco de retraso, así que hay que soltarlo antes). Al acertar, la casa enciende las luces. Se gana al entregar `regalos` regalos; no se puede perder. «me rindo» a los 120 s.
- `"mosaico": true` en un día pone en la foto la etiqueta «tócala y amplíala 🔍». Todas las fotos ampliadas se pueden acercar con pellizco, doble toque o rueda del ratón.
