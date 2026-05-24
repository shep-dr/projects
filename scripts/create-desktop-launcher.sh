#!/bin/bash

# Create macOS Desktop Launcher for MailPriority

DESKTOP="$HOME/Desktop"
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_NAME="MailPriority"

echo "📲 Creating desktop launcher for $APP_NAME..."

# Create a launcher script
LAUNCHER="$DESKTOP/MailPriority.command"

cat > "$LAUNCHER" << 'EOF'
#!/bin/bash
# MailPriority Launcher

PROJECT_DIR="/Users/shep/Documents/GitHub/projects/projects"
SCRIPT_PATH="$PROJECT_DIR/scripts/launch-mailpriority.sh"

# Check if node_modules exists, if not show setup message
if [ ! -d "$PROJECT_DIR/node_modules" ]; then
    osascript << APPLESCRIPT
        tell application "System Events"
            activate
            display dialog "MailPriority needs to be set up first.\\n\\nPlease run:\\n\\ncd $PROJECT_DIR\\nnpm install\\npip install flask flask-cors" buttons {"OK"} default button 1
        end tell
APPLESCRIPT
    exit 1
fi

# Launch in Terminal so user can see app output
osascript << APPLESCRIPT
    tell application "Terminal"
        activate
        do script "cd \"$PROJECT_DIR\" && bash \"$SCRIPT_PATH\""
    end tell
APPLESCRIPT
EOF

chmod +x "$LAUNCHER"

# Also create an alternative Automator-style app launcher
AUTOMATOR_APP="$DESKTOP/MailPriority.app"

# Create the .app bundle structure
mkdir -p "$AUTOMATOR_APP/Contents/MacOS"
mkdir -p "$AUTOMATOR_APP/Contents/Resources"

cat > "$AUTOMATOR_APP/Contents/MacOS/MailPriority" << 'EOF'
#!/bin/bash
PROJECT_DIR="/Users/shep/Documents/GitHub/projects/projects"
SCRIPT_PATH="$PROJECT_DIR/scripts/launch-mailpriority.sh"
LOGFILE="/tmp/mailpriority-app-launch.log"

echo "--- MailPriority app launch ---" >> "$LOGFILE"
echo "DATE: $(date)" >> "$LOGFILE"
echo "PWD: $(pwd)" >> "$LOGFILE"
echo "BASH: $BASH" >> "$LOGFILE"
echo "PATH: $PATH" >> "$LOGFILE"
echo "PROJECT_DIR: $PROJECT_DIR" >> "$LOGFILE"
echo "SCRIPT_PATH: $SCRIPT_PATH" >> "$LOGFILE"

echo "Opening Terminal to run the launcher" >> "$LOGFILE"

osascript <<APPLESCRIPT
    tell application "Terminal"
        activate
        do script "cd \"$PROJECT_DIR\" && bash \"$SCRIPT_PATH\""
    end tell
APPLESCRIPT

EXIT_CODE=$?
echo "EXIT_CODE: $EXIT_CODE" >> "$LOGFILE"
echo "--- END ---" >> "$LOGFILE"
EOF

chmod +x "$AUTOMATOR_APP/Contents/MacOS/MailPriority"

cat > "$AUTOMATOR_APP/Contents/Info.plist" << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>MailPriority</string>
    <key>CFBundleName</key>
    <string>MailPriority</string>
    <key>CFBundleIdentifier</key>
    <string>com.mailpriority.launcher</string>
    <key>CFBundleVersion</key>
    <string>1.0</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleSignature</key>
    <string>????</string>
</dict>
</plist>
EOF

# Create a simple icon (using system app icon as placeholder)
cp /System/Applications/Mail.app/Contents/Resources/AppIcon.icns "$AUTOMATOR_APP/Contents/Resources/AppIcon.icns" 2>/dev/null || true

echo "✅ Desktop launcher created!"
echo ""
echo "You now have two options on your Desktop:"
echo "  1. MailPriority.command - Double-click to run"
echo "  2. MailPriority.app - Double-click to run"
echo ""
echo "Before first use, make sure to run:"
echo "  cd ~/Documents/GitHub/projects/projects"
echo "  npm install"
echo "  pip install flask flask-cors"
echo ""
echo "Then you can double-click either launcher from your Desktop!"
