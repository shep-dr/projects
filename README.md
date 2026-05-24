# MailPriority

🚀 **AI-powered email priority ranking for macOS Mail**

An elegant desktop application that analyzes your emails and ranks them by importance using intelligent scoring based on sender reputation, subject keywords, and content analysis.

## Features

✨ **Smart Priority Ranking** - AI analyzes emails by:
- Sender reputation and domain
- Urgent keywords in subject and content
- Email recency
- Content length and complexity

📧 **macOS Mail Integration** - Direct access to your Mail app's emails

🎨 **Beautiful UI** - Modern, intuitive interface for easy email management

⚡ **Fast Analysis** - Quickly process your inbox and see priority scores

🏷️ **Action Items** - Mark emails as important or move to spam directly

## System Requirements

- macOS 10.15 or later
- Node.js 16+ and npm
- Python 3.8+ (for backend analysis)

## Installation & Setup

### Quick Setup (One Command)

```bash
cd /Users/shep/Documents/GitHub/projects/projects
chmod +x setup.sh
./setup.sh
```

This will:
- Install all Node.js dependencies
- Install Python dependencies (Flask)
- Create desktop launcher icons
- You're ready to go!

### After Setup - Launch the App

You now have **two ways** to open the app:

**Option 1: Desktop Icon** (Easiest)
- Look on your Desktop for **MailPriority.app**
- Double-click it to launch
- The app automatically starts the Python backend and opens the UI

**Option 2: Desktop Script** 
- Or double-click **MailPriority.command** on your Desktop

**Option 3: Manual Start**

If you prefer to start manually, open two terminals:

Terminal 1 (Python Backend):
```bash
cd /Users/shep/Documents/GitHub/projects/projects
python3 backend/app.py
```

Terminal 2 (Electron App):
```bash
cd /Users/shep/Documents/GitHub/projects/projects
npm start
```

### System Requirements

- macOS 10.15 or later
- Node.js 16+ and npm (if not installed: `brew install node`)
- Python 3.8+ (if not installed: `brew install python3`)

## Development

- **Frontend**: React + TypeScript
- **Desktop**: Electron
- **Backend**: Flask (Python)
- **Mail Integration**: AppleScript/JXA

### Project Structure

```
.
├── src/                    # React + Electron source
│   ├── main.ts            # Electron main process
│   ├── preload.ts         # IPC bridge
│   ├── App.tsx            # Main React component
│   └── index.tsx          # React entry point
├── backend/               # Python ML backend
│   └── app.py            # Flask API server
├── scripts/              # AppleScript utilities
│   └── getEmails.applescript
├── public/               # Static assets
└── package.json          # Node.js dependencies
```

## How It Works

1. **Email Retrieval**: Fetches emails from Mail app via AppleScript
2. **Analysis**: Python backend analyzes each email:
   - Extracts sender domain and checks against known patterns
   - Scans subject for urgent/spam keywords
   - Analyzes content for priority indicators
   - Considers email age
3. **Scoring**: Combines factors into a 0-1 priority score
4. **Display**: Shows emails sorted by priority in the UI

## Scoring Algorithm

Each email receives a score (0-1) based on:
- **Sender (20%)**: Known VIPs, corporate domains boost score
- **Subject (30%)**: Urgent keywords increase priority
- **Content (30%)**: Keyword analysis and length
- **Recency (10%)**: Newer emails get slight boost

Scores map to priorities:
- **0.8-1.0**: High priority (red)
- **0.5-0.8**: Medium priority (orange)
- **0-0.5**: Low priority (green)

## Building for Distribution

```bash
npm run build
```

Creates a packaged macOS app in `dist/`

## Troubleshooting

**"Mail app not accessible"**
- Ensure Mail app is running
- Grant Terminal/Electron microphone/camera permissions in System Preferences
- Check that AppleScript access is enabled

**"Backend connection failed"**
- Verify Python backend is running on port 5000
- Check that Flask is installed: `pip install flask flask-cors`

**"Emails not loading"**
- Restart Mail app
- Try giving Terminal full disk access in System Preferences > Security

## Future Enhancements

- [ ] Machine learning model training on user feedback
- [ ] Custom rule creation UI
- [ ] Integration with Gmail, Outlook, etc.
- [ ] Scheduled email analysis
- [ ] Natural language search
- [ ] Email templates and quick replies

## License

MIT

---

Built with ❤️ for email sanity
