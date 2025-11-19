current_date=$(date "+%Y%m%d%H%M%S")
backup_file="/root/backup/data_backup_${current_date}.tar.gz"

container_name="CONTAINER_NAME_HERE"

docker exec -t "$container_name" sh -c "cd /opt/FiveM && tar -czf /tmp/backup.tar.gz ."
docker cp "$container_name":/tmp/backup.tar.gz "$backup_file"
docker exec -t "$container_name" sh -c "rm /tmp/backup.tar.gz"

echo "Backup completed: $backup_file"
