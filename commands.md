# Guia rapida CAP + TypeScript

Regla base: ejecuta todos los comandos dentro de la carpeta del proyecto CAP.

Proyecto actual: `CAP-YT/superbooks`

## 1. Crear proyecto CAP

```bash
npm init -y
npm add @sap/cds
npm add @cap-js/sqlite
cds init
cds add sample

```

## IMPORTANTE

```bash
cds init asset-tracking-app --add typescript. //PARA TS

```

## 2. Crear proyecto CAP con nombre

```bash
cds init nombre_proyecto
```

## 3. Modelado y servicios

- Crear entidades en `db/schema.cds`.
- Crear servicios en la carpeta `srv`.

## 4. Datos de ejemplo

```bash
cds add data --records 10
```

Puedes cambiar `10` por la cantidad que necesites.

## 5. Levantar servidor en desarrollo

```bash
cds watch
```

## 6. Cuando cambias entidades en `db/schema.cds`

```bash
cds deploy --to sqlite
cds watch
```

## 7. Generar o actualizar tipos TypeScript de CAP

```bash
npm run cds:typer
```

Este script genera la carpeta `@cds-models` dentro del proyecto.

## 8. Auth y configuracion

```bash
cds env get requires.auth
```

Sirve para revisar la configuracion de autenticacion activa.

## 9. Query OData util

```text
?$expand=EntidadHija
```

Sirve para traer datos relacionados.

## 10. MCP servers (si hace falta reinstalar global)

```bash
npm install -g @cap-js/mcp-server @sap-ux/fiori-mcp-server
```

## 11. Atajo VS Code

`Ctrl + Shift + P`

## 12. Nota de estilo CDS

Puedes usar `@path: '/admin'` para exponer rutas en servicios.

## 13. Cuando Avece Falla neceistamos compilar

cds compile db/schema.cds --to sql.

## 14. Attachments

npm add @cap-js/attachments


