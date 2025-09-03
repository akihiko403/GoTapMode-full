# GoTapMode

A complete NFC card management system with secure card validation, user profiles, and administrative controls. GoTapMode enables users to create, manage, and interact with NFC cards for digital identity and contact sharing.

## 🚀 Features

- **🔐 Secure NFC Card Management**: Create and validate NFC cards with unique identifiers
- **👤 User Profile System**: Complete profile management with contact information
- **🎯 Card Activation Flow**: Secure card activation with expiry date support
- **🛡️ Tamper-Proof Security**: UID validation to prevent card tampering
- **📊 Analytics Dashboard**: Track card usage and view statistics
- **👨‍💼 Admin Panel**: Full administrative interface for system management
- **📱 Web NFC Integration**: Modern browser-based NFC card reading and writing

## 🏗️ Architecture

### Backend (Laravel API)
- **Framework**: Laravel 11.x with PHP 8.3
- **Database**: SQLite (configurable to MySQL/PostgreSQL)
- **Authentication**: JWT-based secure authentication
- **API**: RESTful API with comprehensive endpoints

### Frontend (Vue.js SPA)
- **Framework**: Vue.js 3 with Composition API
- **Build Tool**: Vite for fast development and building
- **Styling**: Tailwind CSS for modern, responsive design
- **NFC**: Web NFC API for browser-based card interaction

## 🎯 Use Cases

- **Digital Business Cards**: Share contact information via NFC
- **Event Management**: Check-in systems with NFC cards
- **Access Control**: Secure entry systems with card validation
- **Identity Management**: Digital identity cards with profile data
- **Marketing**: Interactive NFC cards for product information

## 🚀 Quick Start

### Prerequisites
- PHP 8.3+
- Node.js 18+
- Composer
- NFC-enabled device (for testing)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/akihiko403/GoTapMode.git
   cd GoTapMode
   ```

2. **Backend Setup**
   ```bash
   cd backend
   composer install
   cp .env.example .env
   php artisan key:generate
   php artisan migrate
   php artisan db:seed --class=AdminUserSeeder
   php artisan serve
   ```

3. **Frontend Setup**
   ```bash
   cd frontend
   npm install
   cp .env.example .env
   npm run dev
   ```

4. **Or use the startup script**
   ```bash
   start-all.bat  # Windows
   ```

## 📱 NFC Card Flow

```mermaid
graph TD
    A[NFC Card Tap] --> B[Read UID & URL]
    B --> C{Card Registered?}
    C -->|No| D[Show Error: Invalid Card]
    C -->|Yes| E{Card Expired?}
    E -->|Yes| F[Show Error: Card Expired]
    E -->|No| G{Card Activated?}
    G -->|No| H[Redirect to Activation]
    G -->|Yes| I[Show User Profile]
```

## 🔧 Configuration

### Environment Variables

**Backend (.env)**
```env
APP_URL=http://localhost:8000
DB_CONNECTION=sqlite
JWT_SECRET=your-jwt-secret
FRONTEND_URL=https://GoTapMode.info
```

**Frontend (.env)**
```env
VITE_API_BASE=http://localhost:8000/api
VITE_FRONTEND_BASE=https://GoTapMode.info
```

## 📁 Project Structure

```
GoTapMode/
├── backend/                 # Laravel API
│   ├── app/
│   │   ├── Http/Controllers/
│   │   ├── Models/
│   │   └── Services/
│   ├── database/
│   │   ├── migrations/
│   │   └── seeders/
│   └── routes/
├── frontend/                # Vue.js SPA
│   ├── src/
│   │   ├── admin/          # Admin components
│   │   ├── user/           # User components
│   │   ├── components/     # Shared components
│   │   └── config/         # API configuration
│   └── public/
├── caddy.exe               # Web server
├── Caddyfile              # Server configuration
└── start-all.bat          # Startup script
```

## 🔐 API Endpoints

### Card Management
- `POST /api/cards/issue` - Create new NFC card
- `POST /api/cards/activate` - Activate card
- `GET /api/cards/{uid}` - Get card by UID
- `POST /api/cards/validate` - Validate card with UID

### Authentication
- `POST /api/auth/login` - User login
- `POST /api/admin/login` - Admin login

## 🛡️ Security Features

- **Card UID Validation**: Prevents tampering by validating unique card identifiers
- **JWT Authentication**: Secure token-based authentication
- **Activation Codes**: Cryptographically secure card activation
- **Expiry Dates**: Automatic card expiration handling
- **Admin Access Control**: Role-based administrative permissions

## 🌐 Browser Compatibility

| Browser | NFC Support | Status |
|---------|-------------|---------|
| Chrome/Edge | ✅ Full | Recommended |
| Firefox | ⚠️ Limited | Partial support |
| Safari | ❌ None | Fallback mode |

## 🚀 Development

### Backend Development
```bash
cd backend
php artisan serve          # Start Laravel server
php artisan migrate        # Run migrations
php artisan test           # Run tests
```

### Frontend Development
```bash
cd frontend
npm run dev               # Start Vite dev server
npm run build             # Build for production
npm run preview           # Preview production build
```

## 📊 Deployment

### Production Setup
1. Configure environment variables for production
2. Build frontend: `npm run build`
3. Set up web server (Caddy/Nginx/Apache)
4. Configure SSL certificates
5. Set up database (MySQL/PostgreSQL for production)

### Caddy Server
The project includes Caddy configuration for easy deployment:
- Automatic HTTPS
- Reverse proxy to backend
- Static file serving for frontend

## 🧪 Testing

### Manual Testing
- NFC card reading and writing
- User authentication flows
- Admin panel functionality
- Responsive design across devices

### Browser Testing
- Chrome/Edge (full NFC support)
- Firefox (limited NFC support)
- Mobile browsers with NFC

## 📞 Support

For technical support or questions about GoTapMode:

- Check the browser console for error messages
- Ensure NFC is enabled on your device
- Verify API connectivity and configuration
- Contact the development team for assistance

## 📄 Documentation

- [Backend API Documentation](./backend/README.md)
- [Frontend Documentation](./frontend/README.md)

## 📄 License

This project is proprietary software. All rights reserved.

---

**GoTapMode** - Revolutionizing digital identity with NFC technology.
