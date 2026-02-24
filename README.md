# AumatizationStorePet

Suite de pruebas automatizadas para la API de Petstore usando Karate, ejecutada con Maven y organizada por runners y tags.

## Tecnologias utilizadas

- Java-17
- Maven
- Karate DSL

## Casos de prueba

Este proyecto contiene pruebas automatizadas para validar la funcionalidad de la API de Petstore, cubriendo:

- User : Pruebas de creación, consulta, actualización, eliminación, login y logout de usuarios.
- Store: Pruebas de creación, consulta y eliminación de órdenes.

Cada módulo incluye escenarios happy path (flujos exitosos) y unhappy path (casos de error y validaciones negativas).

## Ejecucion de pruebas


### Por runner

```powershell
mvn clean test -Dtest=UserRunner
```

```powershell
mvn clean test -Dtest=StoreRunner
```

### Runner + tag (Comandos para Terminal)

#### User

```powershell
mvn clean test -Dtest=UserRunner -Dkarate.options='--tags @happy'
```

```powershell
mvn clean test -Dtest=UserRunner -Dkarate.options='--tags @unhappy'
```

#### Store

```powershell
mvn clean test -Dtest=StoreRunner -Dkarate.options='--tags @happy'
```

```powershell
mvn clean test -Dtest=StoreRunner -Dkarate.options='--tags @unhappy'
```
