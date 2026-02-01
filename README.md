# 🛋️ Procrastinator 300 - Your Ultimate Escape Tool

**BellyBuddy - Your Daily "Avoid Work" Guide** *De ce să lucrezi azi, când poți amâna pe mâine cu stil?*

---

## 🚀 Despre Proiect
**Procrastinator 3000** este o aplicație Flutter interactivă creată pentru a transforma lenea într-o experiență gamificată. Aceasta nu este doar un simplu To-Do list, ci un companion care te ajută să găsești scuza perfectă și chiar să îți planifici evadarea de la muncă prin link-uri externe utile.

### ✨ Funcționalități Cheie
* **Interfață Interactivă (Joc):** Un buton de "Start Work" care fuge de degetul utilizatorului, testându-i reflexele (și dorința de a munci).
* **Sistem de Deblocare:** Scuzele nu sunt vizibile de la început; trebuie să "prinzi" butonul pentru a câștiga o scuză nouă.
* **Colecție de Scuze:** O galerie modernă cu scuzele deblocate, organizată cu tab-uri pentru favorite.
* **Planuri de Evadare:** Fiecare scuză are o acțiune externă integrată (ex: comandă pizza, caută bilete de avion, cere azil la NASA).
* **Arhitectură Curată:** Cod modular, separarea logicii de UI și utilizarea de widget-uri reutilizabile.

---

## 📸 Screenshot-uri
Aici poți vedea aplicația în acțiune:

| Home Screen (Jocul) | Colecție Scuze | Detalii & Acțiune |
| :---: | :---: | :---: |
| ![Home](repo-assets/home.png) | ![Collection](repo-assets/collection.png) | ![Details](repo-assets/details.png) |

---

## 🛠️ Tehnologii și Concepte Utilizate
* **Flutter & Dart** - Framework-ul principal.
* **Custom Animations:** `AnimatedPositioned` și `Curves` pentru mișcarea butonului.
* **Navigation:** `Navigator` pentru trecerea între cele 5 ecrane și `Drawer` pentru meniul lateral.
* **State Management:** Gestiunea listelor dinamice de obiecte (`unlockedExcuses`).
* **URL Launcher:** Integrare cu browsere externe pentru funcționalități reale.
* **Hero Animations:** Tranziții fluide ale imaginilor între ecrane.

---

## 🏗️ Structura Proiectului
Proiectul respectă standardele de "Clean Code":
- `lib/common/`: Constante de text și teme.
- `lib/data/`: Gestionarea datelor (mock database).
- `lib/models/`: Definirea claselor de date (Modelul `Excuse`).
- `lib/screens/`: Toate cele 5+ ecrane ale aplicației.
- `lib/widgets/`: Componente vizuale reutilizabile (Drawer, Card-uri).

---

## ⚙️ Instalare și Rulare
1. Clonează repository-ul.
2. Rulează `flutter pub get` pentru a instala dependențele (în special `url_launcher`).
3. Conectează un dispozitiv și rulează `flutter run`.