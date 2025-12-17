<!-- HEADER: BEGIN -->
<div align="center">

<img src="asset/logo/GovSiteX.png" alt="GovSiteX" height="120" />

# GovSiteX  
**Government Website Content Management System**

![Status](https://img.shields.io/badge/status-active-success)
![Platform](https://img.shields.io/badge/platform-government-blue)
![PHP](https://img.shields.io/badge/PHP-7.x+-8892BF)
![Framework](https://img.shields.io/badge/Framework-CodeIgniter-red)
![License](https://img.shields.io/badge/license-Government%20Use-green)
![Maintained](https://img.shields.io/badge/maintained-yes-brightgreen)
![Last Commit](https://img.shields.io/github/last-commit/HVzz24/GovSiteX)


GovSiteX is a web-based Content Management System (CMS) specifically designed for government institutions, including city, district, and sub-district offices. It provides a structured, secure, and scalable platform to manage public information, news, services, and digital content through a modern government-ready template.

---
</div>
<!-- HEADER: END -->

## 📑 Table of Contents

- [GovSiteX](#govsitex)
- [Key Features](#key-features)
  - [CMS Core](#cms-core)
  - [News & Information](#news--information)
  - [Events & Public Engagement](#events--public-engagement)
  - [Media Management](#media-management)
  - [User & Administration](#user--administration)
  - [Performance & Infrastructure](#performance--infrastructure)
- [Project Structure (Overview)](#project-structure-overview)
- [Main Modules](#main-modules)
- [Requirements](#requirements)
- [Quick Start (Local Development)](#quick-start-local-development)
- [Showcase](#showcase)
  - [Homepage](#homepage)
  - [Admin Dashboard](#admin-dashboard)
  - [News Management](#news-management)
  - [Events & Agenda](#events--agenda)
  - [Media Gallery](#media-gallery)


## 🚀 Key Features

### CMS Core
- Government-oriented CMS architecture
- Modular structure with clean separation between core logic and templates
- Default theme located under `template/govsitex`

### News & Information
- **News Management (Berita)**: Create, edit, publish, and categorize news articles  
- **Categories & Tags**: Content taxonomy for better navigation and filtering  
- **Static Pages**: Editable static content pages (profiles, regulations, services)

### Events & Public Engagement
- **Events / Agenda**: Manage public events and official agendas  
- **Announcements**: Publish official notices and public announcements  
- **Consultation & Feedback**: Public consultation module for citizen inquiries  
- **Polling / Surveys**: Create polls and collect public feedback

### Media Management
- **Image Galleries & Albums**: Upload and manage image collections  
- **Media & Playlists**: Video and audio playlist support  
- **Slider & Logo Management**: Homepage sliders and branding assets  
- **File Downloads**: Securely manage downloadable public documents

### User & Administration
- **User & Contributor Management**: Admin and contributor roles  
- **Admin Interface**: Centralized administration dashboard  
- **WYSIWYG Editor**: CKEditor integration  
- **File Manager**: KCFinder for upload and file browsing

### Performance & Infrastructure
- **Template System**: Reusable templating via `Template.php`  
- **Caching & Performance**: Cache directory and optional Memcached support  
- **RSS Feed**: RSS feed generation (`rss.xml`)  
- **Logging & Error Handling**: Application logs and error views  
- **Database Migration**: Migration support for system upgrades

---

## 📂 Project Structure (Overview)
```
GovSiteX/
├─ application/
│ ├─ controllers/
│ ├─ models/
│ ├─ views/
│ │ ├─ administrator/
│ │ └─ govsitex/
│ ├─ libraries/
│ │ └─ Template.php
│ ├─ helpers/
│ ├─ cache/
│ └─ config/
│ ├─ database.php
│ └─ migration.php
├─ template/
│ └─ govsitex/
├─ img_galeri/
├─ img_album/
├─ img_video/
├─ img_playlist/
├─ files/
├─ ckeditor/
├─ kcfinder/
├─ logs/
├─ errors/
└─ rss.xml
```

---

## 🧩 Main Modules

| Module | Description |
|------|-------------|
| CMS Core | Core CMS logic tailored for government websites |
| News (Berita) | News publishing with categories and detail pages |
| Events / Agenda | Official agenda and event management |
| Galleries & Albums | Image upload and album management |
| Downloads | Public document download management |
| Static Pages | Editable government information pages |
| Contact & Messages | Public contact form and inbox |
| Consultation | Public consultation and feedback |
| Polling | Surveys and public opinion polling |
| Media & Playlists | Video and audio content management |
| Slider & Logo | Homepage visual management |
| Users & Contributors | Role-based user management |

---

## ⚙️ Requirements

- PHP 7.x or higher  
- MySQL / MariaDB  
- Apache Web Server  
- XAMPP / LAMP / WAMP environment  

---

## 🛠️ Quick Start (Local Development)

1. Clone or place the project inside your web root

2. Create a database and import the SQL file: DATABASE/govsitex.sql

3. Configure database connection:
application/config/database.php

4. Start **Apache** and **MySQL** via XAMPP.

5. Open in browser
- Base: http://localhost/GovSiteX
- Administrator: http://localhost/GovSiteX/administrator
```
Username: admin
Password: admin
```

## 🖼️ ShowCase

### Homepage
<img src="asset/showcase/hompageGIF.gif" alt="Homepage" class="full-img">
Modern and responsive government homepage using the GovSiteX premium template.

### Admin Dashboard
<img src="asset\showcase\admindashboard.gif" alt="Admin Dashboard" class="full-img">
Centralized admin panel for managing content, users, and public services.

### News Management
<img src="asset\showcase\news-management.gif" alt="News Management" class="full-img">
Create, edit, and publish government news with categories and tags.

### Events & Agenda
<img src="asset\showcase\agenda-management.gif" alt="Agenda Management" class="full-img">
Manage official events and public agendas in a structured format.

### Media Gallery
<img src="asset\showcase\gallery-module.gif" alt="Gallery Module" class="full-img">
Image gallery and album management for public documentation.
