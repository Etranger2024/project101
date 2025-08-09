# Turing Mall - Modern E-commerce Platform

<img src="https://img.shields.io/badge/Java-11+-orange.svg" alt="Java 11+"/>
<img src="https://img.shields.io/badge/Spring%20Boot-3.2.2-brightgreen.svg" alt="Spring Boot 3.2.2"/>
<img src="https://img.shields.io/badge/Vue.js-2.7.2-blue.svg" alt="Vue.js 2.7.2"/>
<img src="https://img.shields.io/badge/MySQL-8.0-blue.svg" alt="MySQL 8.0"/>

Turing Mall is a comprehensive e-commerce platform built with modern technologies including Spring Boot 3.2.2, Vue.js, and MySQL. It features a complete admin management system and mobile shopping interface.

## 🚀 Quick Start

### Prerequisites

- **Java 11+**
- **MySQL 8.0+**
- **Node.js 16+**
- **Maven 3.6+**

### 1. Clone Repository

```bash
git clone <your-repository-url>
cd "Mall 2"
```

### 2. Database Setup

```sql
-- Create database
CREATE DATABASE turing_mall CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Import database schema (run SQL files in order)
-- Located in: mall/document/sql/
```

### 3. Configuration

Update database settings:

```yaml
# mall/mall-admin/src/main/resources/application-simple.yml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/turing_mall?useUnicode=true&characterEncoding=utf-8&serverTimezone=Asia/Shanghai
    username: root
    password: your_password
```

### 4. Backend Services

#### Start Portal API (Port 8085)
```bash
cd mall/mall-portal
mvn spring-boot:run -Dspring-boot.run.profiles=simple
```

#### Start Admin API (Port 8081)
```bash
cd mall/mall-admin
mvn spring-boot:run -Dspring-boot.run.profiles=simple
```

### 5. Frontend Applications

#### Admin Panel (Port 8090)
```bash
cd mall/mall-admin-web
npm install
npm run dev
```



## 📱 Access Applications

### Admin Panel
- **URL**: http://localhost:8090
- **Test Account**: 
  - Username: `admin` / Password: `macro123`
  - Username: `test` / Password: `macro123`

## 🏗️ Project Structure

```
Turing Mall/
├── mall/                       # Backend services
│   ├── mall-common/           # Common utilities
│   ├── mall-mbg/              # MyBatis generator
│   ├── mall-security/         # Security module
│   ├── mall-portal/           # Shopping API (port 8085)
│   ├── mall-admin/            # Admin API (port 8081)
│   └── document/              # Documentation & SQL
├── mall-admin-web/            # Admin frontend (port 8090)
├── mall-app-web/              # Mobile frontend (uni-app)
└── README.md                  # This file
```

## ⚙️ Configuration Files

- `mall/mall-admin/src/main/resources/application-simple.yml` - Admin API config
- `mall/mall-admin-web/config/dev.env.js` - Frontend API endpoint
- `mall-app-web/common/config.js` - Mobile app config

## 🛠️ Technology Stack

### Backend
- **Framework**: Spring Boot 3.2.2
- **Database**: MySQL 8.0
- **ORM**: MyBatis
- **Security**: Spring Security + JWT
- **Documentation**: Swagger/OpenAPI

### Frontend
- **Admin Panel**: Vue.js 2.7.2 + Element UI
- **Mobile App**: uni-app (Vue.js based)
- **Build Tools**: webpack, Maven

## 📦 Core Features

### Admin Management
- Product management (CRUD, categories, attributes)
- Order management and tracking
- User and permission management
- Marketing tools (coupons, promotions)
- Inventory management
- Analytics dashboard

### Shopping Experience
- Product browsing and search
- Shopping cart functionality
- Order placement and tracking
- User account management
- Mobile-responsive design

## 🔧 Development

### Package Structure
```
src/main/java/
└── com/
    └── turing/
        └── mall/           # Updated package name
            ├── config/     # Configuration classes
            ├── controller/ # REST controllers
            ├── service/    # Business logic
            └── model/      # Data models
```

## 🚀 Deployment

### Production Build

```bash
# Backend
mvn clean package -Dmaven.test.skip=true

# Admin Frontend
cd mall-admin-web
npm run build

# Mobile App
# Build using HBuilderX for target platforms
```

## 📄 License

This project is licensed under the MIT License.

## 💬 Support

For questions and support, please create an issue in the repository.

---

Built with ❤️ using modern web technologies.