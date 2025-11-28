#!/bin/bash
# 快速传输脚本
# 使用方法: ./quick_transfer.sh root@新服务器IP /目标目录

if [ $# -lt 2 ]; then
    echo "使用方法: $0 <新服务器地址> <目标目录>"
    echo "示例: $0 root@192.168.1.100 /backup"
    exit 1
fi

NEW_SERVER=$1
TARGET_DIR=$2

echo "=========================================="
echo "开始传输备份文件到新服务器"
echo "服务器: $NEW_SERVER"
echo "目标目录: $TARGET_DIR"
echo "=========================================="
echo ""

# 查找最新的备份文件
PROJECT_FILE=$(ls -t /www/server/server/openim-projects_*.tar.gz 2>/dev/null | head -1)
DB_FILE=$(ls -t /www/server/server/database_backup_*.tar.gz 2>/dev/null | head -1)

if [ -z "$PROJECT_FILE" ] || [ -z "$DB_FILE" ]; then
    echo "错误: 未找到备份文件"
    exit 1
fi

echo "项目压缩包: $PROJECT_FILE"
echo "数据库备份: $DB_FILE"
echo ""

# 传输项目压缩包
echo "1. 传输项目压缩包..."
rsync -avz --progress "$PROJECT_FILE" "${NEW_SERVER}:${TARGET_DIR}/" || {
    echo "使用 scp 作为备选方案..."
    scp "$PROJECT_FILE" "${NEW_SERVER}:${TARGET_DIR}/"
}

# 传输数据库备份包
echo ""
echo "2. 传输数据库备份包..."
rsync -avz --progress "$DB_FILE" "${NEW_SERVER}:${TARGET_DIR}/" || {
    echo "使用 scp 作为备选方案..."
    scp "$DB_FILE" "${NEW_SERVER}:${TARGET_DIR}/"
}

# 传输校验和文件
if [ -f "/www/server/server/backup_checksums.md5" ]; then
    echo ""
    echo "3. 传输校验和文件..."
    scp /www/server/server/backup_checksums.md5 "${NEW_SERVER}:${TARGET_DIR}/"
fi

# 传输说明文档
if [ -f "/www/server/server/transfer_guide.md" ]; then
    echo ""
    echo "4. 传输说明文档..."
    scp /www/server/server/transfer_guide.md "${NEW_SERVER}:${TARGET_DIR}/"
fi

echo ""
echo "=========================================="
echo "传输完成！"
echo "=========================================="
echo ""
echo "在新服务器上验证文件:"
echo "  ssh $NEW_SERVER"
echo "  ls -lh $TARGET_DIR/*.tar.gz"
echo "  md5sum -c $TARGET_DIR/backup_checksums.md5"
