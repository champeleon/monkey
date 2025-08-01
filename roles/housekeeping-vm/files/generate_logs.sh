!/bin/bash

# Direktori target
TARGET_DIR="/var/log/generate_logs"

# Jumlah file yang ingin dibuat
NUM_FILES=20

# Ukuran setiap file (1GB)
FILE_SIZE="1G"

# Buat direktori jika belum ada
mkdir -p "$TARGET_DIR"

echo "Membuat $NUM_FILES file log di $TARGET_DIR, masing-masing sebesar $FILE_SIZE ..."

# Loop untuk membuat file
for i in $(seq 1 $NUM_FILES); do
  FILE_NAME="fake_log_${i}.log"
  FILE_PATH="${TARGET_DIR}/${FILE_NAME}"

  echo "Membuat $FILE_PATH ..."
  fallocate -l $FILE_SIZE "$FILE_PATH"

  # Cek apakah berhasil dibuat
  if [ -f "$FILE_PATH" ]; then
    echo "✓ Berhasil: $FILE_NAME"
  else
    echo "✗ Gagal: $FILE_NAME"
  fi
done

echo "Selesai."
