system_maintenance.sh
set -eu0 pipefail
BACKUP_DIR= "/tmp/log/backups"
TIMESTAMP= $(date)
TIMESTAMP= $(date +"%Y%m%d_%H%M%S")
q
mkdir -p "BACKUP_DIR"
chmod 750 "$BACKUP_DIR"
if [-d "/var/log"];then
tar -czf "$BACKUP_DIR/logs_$TIMESTAMP.tar.gz" /var/log/*.log 2>/dev/null || true
echo"backup created at $BACKUP_DIR/logs_TIMESTAMP.tar.gz"
fi
echo"Maintenance completed successfully at $TIMESTAMP."
