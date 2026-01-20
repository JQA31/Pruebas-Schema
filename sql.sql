/*Devuelve como resultado los nombres de mis bases de datos.*/
SELECT schema_name FROM INFORMATION_SCHEMA.SCHEMATA;

/*Devuelve como resultado los nombres de las tablas.*/
SELECT table_name FROM INFORMATION_SCHEMA.TABLES WHERE table_schema = 'preguntadaw';

/*Devuelve como resultado la estructura de una tabla*/
SELECT column_name, data_type, is_nullable, column_default 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE table_name = 'juego' AND table_schema = 'preguntadaw';