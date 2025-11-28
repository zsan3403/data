#!/bin/bash
# 分割大文件脚本
BACKUP_FILE="database_backup_20251128_185705.tar.gz"
SPLIT_SIZE=90M

if [ -f "$BACKUP_FILE" ]; then
    echo "分割文件: $BACKUP_FILE"
    split -b $SPLIT_SIZE "$BACKUP_FILE" "${BACKUP_FILE}.part"
    echo "✓ 分割完成"
    ls -lh ${BACKUP_FILE}.part* | awk '{print "  " $9 " (" $5 ")"}'
    echo ""
    echo "合并命令（在新服务器）:"
    echo "  cat ${BACKUP_FILE}.part* > $BACKUP_FILE"
else
    echo "文件不存在: $BACKUP_FILE"
fi
