# MailPriority Development Notes

## Quick Start

1. **One-time setup:**
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```

2. **Development:**
   - Terminal 1: `python3 backend/app.py` (starts Flask on :5000)
   - Terminal 2: `npm start` (starts Electron app with React dev server)

3. **Build for production:**
   ```bash
   npm run build
   ```

## Key Architecture

### Electron Main Process (`src/main.ts`)
- Manages application window
- IPC handlers for Mail integration
- Calls AppleScript to access Mail app
- Communicates with Python backend

### React Frontend (`src/App.tsx`)
- Email list view with priority badges
- Detail panel for selected email
- Action buttons (Mark as important, Move to spam)
- Real-time sorting by score

### Python Backend (`backend/app.py`)
- Flask REST API on `localhost:5000`
- `POST /analyze` - Analyzes emails
- Scoring algorithm:
  - 20% sender reputation
  - 30% subject line keywords
  - 30% content analysis
  - 10% recency
- Returns scores (0-1) and priority labels

### Mail Integration (`scripts/getEmails.applescript`)
- AppleScript that accesses Mail app
- Extracts: ID, subject, sender, date, snippet
- Returns JSON array of emails

## Important Notes

- **AppleScript Security**: Users may need to grant Electron access to control Mail app
- **Python Path**: Make sure `python3` is in PATH
- **Port Conflicts**: If 3000 or 5000 are in use, update package.json scripts

## Testing the Backend

```bash
# Start backend
python3 backend/app.py

# In another terminal:
curl -X POST http://localhost:5000/analyze \
  -H "Content-Type: application/json" \
  -d '{
    "emails": [{
      "id": "test",
      "subject": "URGENT: Action Required",
      "sender": "boss@company.com",
      "date": "2026-05-22T10:00:00Z",
      "snippet": "This is urgent and needs immediate attention"
    }]
  }'
```

## Common Issues

| Issue | Solution |
|-------|----------|
| Module not found: electron-is-dev | Run `npm install` in root |
| Python: No module flask | Run `pip install flask flask-cors` |
| Mail app not accessible | Restart Mail app, check System Preferences > Security |
| Port 3000 already in use | Change REACT_APP_PORT or kill other processes |
| AppleScript errors | Grant Terminal/Electron full disk access |

## File Organization

- `src/` - React + Electron TypeScript
- `backend/` - Python Flask API
- `scripts/` - AppleScript utilities  
- `public/` - HTML assets
- `dist/` - Compiled Electron app (after build)

## Useful Commands

```bash
# Development
npm start              # Start dev environment

# Building
npm run build         # Package for macOS distribution
npm run electron-build  # Build Electron app only
npm run react-build   # Build React only

# Cleanup
rm -rf node_modules dist build venv
npm install
python3 -m venv venv
```
