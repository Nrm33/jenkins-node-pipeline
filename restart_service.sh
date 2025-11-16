#!/bin/bash
APP_DIR="/var/www/nodeapp"

echo "Stopping old Node.js process..."
pkill -f "node index.js" || true

echo "Cleaning old files..."
rm -rf $APP_DIR/*

echo "Copying new files..."
cp -r /tmp/nodeapp/* $APP_DIR/

echo "Restarting Node.js service..."
cd $APP_DIR
nohup node index.js > app.log 2>&1 &
echo "Node.js restarted successfully."
