#  Libros

Aplicación móvil desarrollada en **Flutter** para la gestión de una biblioteca personal. Permite registrar, editar, eliminar y visualizar libros almacenados en una base de datos local utilizando **SQLite**.

---

##  Características

*  Registro de libros.
*  Edición de información.
*  Eliminación de libros.
*  Calificación mediante estrellas.
*  Almacenamiento local con SQLite.
*  Interfaz moderna con tema personalizado.
*  Estado global usando `ChangeNotifier`.
*  Pantalla de inicio (Splash Screen).

---

## 📂 Estructura del Proyecto

```text
lib/
├── main.dart
├── core/
│   ├── constants/
│   │   └── app_colors.dart        # Paleta de colores centralizada
│   └── theme/
│       └── app_theme.dart         # Tema global de la app
├── models/
│   └── book.dart                  # Modelo de datos
├── database/
│   └── database_helper.dart       # Singleton SQLite + CRUD
├── providers/
│   └── book_provider.dart         # Estado global con ChangeNotifier
├── screens/
│   ├── splash_screen.dart         # Pantalla de inicio animada
│   ├── book_list_screen.dart      # Lista principal
│   └── book_form_screen.dart      # Crear / Editar
└── widgets/
    ├── book_card.dart             # Tarjeta de libro
    ├── book_hero_card.dart        # Tarjeta destacada
    ├── empty_state.dart           # Pantalla vacía
    ├── custom_text_field.dart     # Campo de texto reutilizable
    └── rating_bar.dart            # Barra de calificación
```

---

## Tecnologías Utilizadas

* Flutter
* Dart
* SQLite
* Provider (ChangeNotifier)
* Material Design

---

## Cómo ejecutar el proyecto

1. Clonar el repositorio:

```bash
git clone <URL_DEL_REPOSITORIO>
```

2. Entrar al proyecto:

```bash
cd libros
```

3. Instalar dependencias:

```bash
flutter pub get
```

4. Ejecutar la aplicación:

```bash
flutter run
```

---

##  Objetivo

Desarrollar una aplicación móvil utilizando Flutter que implemente arquitectura organizada, manejo de estado, persistencia de datos local y una interfaz amigable para la administración de libros.

---

##  Autores

**Medina Mallquia, Ailyn**
**Ochoa Marín**

Proyecto desarrollado con Flutter como práctica académica.
