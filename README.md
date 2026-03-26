# 🥋 Karate API Testing Project - Sofka

Este proyecto contiene pruebas automatizadas de API utilizando **Karate + Gradle**, enfocado en validar los endpoints de autenticación (signup y login) del servicio Demoblaze.

---

## 🚀 Descripción

Este proyecto implementa pruebas automatizadas para validar:

- ✅ Registro de usuario (`signup`)
- ✅ Inicio de sesión (`login`)
- ✅ Manejo de respuestas dinámicas (usuario existente vs usuario nuevo)

Se utiliza Karate como framework principal para pruebas de API, aprovechando su sintaxis simple y poderosa basada en Gherkin.

---

## 🧰 Tecnologías utilizadas

- 🥋 Karate (API Testing)
- ⚙️ Gradle
- ☕ Java 17+

---

## 📂 Estructura del proyecto

```
karate-sofka/
│
├── build.gradle.kts
├── settings.gradle.kts
│
└── src/
    └── test/
        ├── java/
        │   └── runners/
        │       └── TestRunner.java
        │
        └── resources/
            └── features/
                ├── signup.feature
                └── login.feature
```

---

## ⚙️ Requisitos

- Java 17 o superior
- Gradle instalado (o usar wrapper `./gradlew`)

---

## ▶️ Cómo ejecutar el proyecto

### 🔹 Ejecutar todas las pruebas

```bash
./gradlew clean test
```

---
### 🔹 Ver reportes

Después de ejecutar:

```
build/karate-reports/karate-summary.html
```

Abrir en navegador para ver resultados detallados.

---

## ⚠️ Consideración importante (signup)

El endpoint de **signup** NO permite registrar usuarios duplicados.

👉 Por lo tanto, debes modificar la variable `username` en el archivo:

```
src/test/resources/features/signup.feature
```

Ejemplo:

```gherkin
* def username = 'test-user-123'
```

🔁 Cambia este valor cada vez que ejecutes la prueba para evitar errores de usuario existente.

---

## 🧠 Comportamiento del API

El API responde de dos formas:

- 🟢 Usuario nuevo:
```
""
```

- 🔴 Usuario existente:
```json
{
  "errorMessage": "This user already exist."
}
```

El proyecto maneja ambos casos dinámicamente en las validaciones.

---

## 🧪 Buenas prácticas implementadas

- Uso de `Background` para configuración común
- Validaciones condicionales según tipo de respuesta
- Separación de features por funcionalidad
- Uso de variables reutilizables

---

## 🚀 Posibles mejoras

- Integración con CI/CD (GitHub Actions, GitLab)
- Data-driven testing con Scenario Outline
- Manejo de múltiples ambientes (dev, qa, prod)
- Integración con reportes avanzados

---

## 👨‍💻 Autor

Proyecto realizado como ejercicio de automatización QA con Karate.

---