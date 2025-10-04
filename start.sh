#!/bin/bash

# Portfolio Website Quick Start Script
# This script starts a local web server to preview your portfolio

echo "🚀 Starting Portfolio Website..."
echo ""

# Check if Python 3 is available
if command -v python3 &> /dev/null; then
    echo "✅ Python 3 found"
    echo "📱 Opening browser at http://localhost:8000"
    echo ""
    echo "Press Ctrl+C to stop the server"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Open browser (works on macOS, Linux, Windows)
    sleep 2 && open http://localhost:8000 2>/dev/null || xdg-open http://localhost:8000 2>/dev/null || start http://localhost:8000 2>/dev/null &

    # Start server
    python3 -m http.server 8000

elif command -v python &> /dev/null; then
    echo "✅ Python found"
    echo "📱 Opening browser at http://localhost:8000"
    echo ""
    echo "Press Ctrl+C to stop the server"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    sleep 2 && open http://localhost:8000 2>/dev/null || xdg-open http://localhost:8000 2>/dev/null || start http://localhost:8000 2>/dev/null &
    python -m SimpleHTTPServer 8000

elif command -v php &> /dev/null; then
    echo "✅ PHP found"
    echo "📱 Opening browser at http://localhost:8000"
    echo ""
    echo "Press Ctrl+C to stop the server"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    sleep 2 && open http://localhost:8000 2>/dev/null || xdg-open http://localhost:8000 2>/dev/null || start http://localhost:8000 2>/dev/null &
    php -S localhost:8000

else
    echo "❌ No suitable web server found"
    echo ""
    echo "Please install one of the following:"
    echo "  - Python 3: https://python.org"
    echo "  - PHP: https://php.net"
    echo "  - Node.js: npm install -g http-server, then run 'http-server'"
    echo ""
    echo "Or simply open index.html in your browser"
    exit 1
fi
