# Pet Store API Testing Project

Este proyecto contiene pruebas de integración automatizadas para la API de Pet Store usando Karate Framework.

## Estructura del Proyecto

```
src/test/java/
├── karate-config.js           # Configuración global de Karate
├── pets/
    ├── features/             # Archivos de pruebas (.feature)
    │   └── pet-store.feature
    ├── helpers/              # Archivos de soporte (datos de prueba)
    │   └── test-data.json
    └── runners/              # Clases Java para ejecutar las pruebas
        └── PetStoreTest.java
```

## Casos de Prueba

El proyecto incluye los siguientes casos de prueba:

1. Añadir una mascota a la tienda
2. Consultar una mascota por ID
3. Actualizar el nombre y estado de una mascota
4. Consultar mascotas por estado

## Prerrequisitos

- Java 11 o superior
- Maven 3.6 o superior

## Instalación

```bash
git clone https://github.com/AlexAgTa/karate-api.git
cd karate-api
```

## Ejecución de las Pruebas

Para ejecutar todas las pruebas:

```bash
mvn test
```

Para ejecutar un feature específico:

```bash
mvn test "-Dkarate.options=--tags @tag"
```

## Reportes

Los reportes se generan automáticamente después de la ejecución en:

```
target/cucumber-html-reports/overview-features.html
```

## Características del Framework

- Ejecución paralela de pruebas
- Generación de reportes detallados con Cucumber Reporting
- Manejo de datos de prueba con archivos JSON
- Configuración por ambiente
- Validaciones de respuesta JSON