#!/bin/bash
if [ ! -f .env ]; then
    echo "ERROR: .env file not found! Create it first."
    exit 1
fi
export $(grep -v '^#' .env | xargs)

echo "Creating filesystem required for server apps..."
sudo mkdir -p $CONFIG_DIR/{plex,qbittorrent,filebrowser,immich-db,immich-ts,portainer}
sudo mkdir -p $DATA_DIR/{media/movies,media/tv,media/books,torrents/movies,torrents/tv,photos}

echo "Initializing FileBrowser files..."
sudo touch $CONFIG_DIR/filebrowser/filebrowser.db
sudo touch $CONFIG_DIR/filebrowser/settings.json

echo "Applying Team Permissions (UID $PUID)..."
sudo chown -R $PUID:$PGID $CONFIG_DIR
sudo chown -R $PUID:$PGID $DATA_DIR
sudo find $CONFIG_DIR $DATA_DIR -type d -exec chmod 755 {} +
sudo find $CONFIG_DIR $DATA_DIR -type f -exec chmod 644 {} +

echo "File system ready. Run 'docker compose up -d' next."