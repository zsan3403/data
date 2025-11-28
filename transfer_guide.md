# 备份文件传输指南

## 需要传输的文件

1. **项目压缩包**: `openim-projects_*.tar.gz` (~34MB)
2. **数据库备份包**: `database_backup_*.tar.gz` (~133MB)

## 传输方法

### 方法 1: 使用 SCP (推荐)

```bash
# 传输项目压缩包
scp /www/server/server/openim-projects_*.tar.gz root@新服务器IP:/目标目录/

# 传输数据库备份包
scp /www/server/server/database_backup_*.tar.gz root@新服务器IP:/目标目录/

# 示例（替换为新服务器信息）
scp /www/server/server/openim-projects_*.tar.gz root@192.168.1.100:/backup/
scp /www/server/server/database_backup_*.tar.gz root@192.168.1.100:/backup/
```

### 方法 2: 使用 RSYNC (支持断点续传，推荐大文件)

```bash
# 传输项目压缩包（显示进度）
rsync -avz --progress /www/server/server/openim-projects_*.tar.gz root@新服务器IP:/目标目录/

# 传输数据库备份包（显示进度）
rsync -avz --progress /www/server/server/database_backup_*.tar.gz root@新服务器IP:/目标目录/

# 示例
rsync -avz --progress /www/server/server/openim-projects_*.tar.gz root@192.168.1.100:/backup/
rsync -avz --progress /www/server/server/database_backup_*.tar.gz root@192.168.1.100:/backup/
```

### 方法 3: 使用 SFTP

```bash
# 启动 SFTP 会话
sftp root@新服务器IP

# 在 SFTP 会话中执行
put /www/server/server/openim-projects_*.tar.gz /目标目录/
put /www/server/server/database_backup_*.tar.gz /目标目录/
quit
```

### 方法 4: 使用 HTTP 服务器（临时）

```bash
# 在当前服务器启动简单 HTTP 服务器
cd /www/server/server
python3 -m http.server 8080

# 在新服务器下载
wget http://当前服务器IP:8080/openim-projects_*.tar.gz
wget http://当前服务器IP:8080/database_backup_*.tar.gz

# 或使用 curl
curl -O http://当前服务器IP:8080/openim-projects_*.tar.gz
curl -O http://当前服务器IP:8080/database_backup_*.tar.gz
```

### 方法 5: 使用云存储（推荐跨网络传输）

```bash
# 上传到阿里云 OSS
ossutil cp /www/server/server/openim-projects_*.tar.gz oss://bucket-name/
ossutil cp /www/server/server/database_backup_*.tar.gz oss://bucket-name/

# 上传到腾讯云 COS
coscmd upload /www/server/server/openim-projects_*.tar.gz /
coscmd upload /www/server/server/database_backup_*.tar.gz /

# 上传到 AWS S3
aws s3 cp /www/server/server/openim-projects_*.tar.gz s3://bucket-name/
aws s3 cp /www/server/server/database_backup_*.tar.gz s3://bucket-name/
```

## 传输前准备

### 1. 检查文件完整性
```bash
# 生成 MD5 校验和
md5sum /www/server/server/openim-projects_*.tar.gz > checksums.md5
md5sum /www/server/server/database_backup_*.tar.gz >> checksums.md5

# 在新服务器验证
md5sum -c checksums.md5
```

### 2. 压缩所有文件（可选）
```bash
# 将所有备份打包成一个文件
cd /www/server/server
tar -czf all_backups_$(date +%Y%m%d_%H%M%S).tar.gz openim-projects_*.tar.gz database_backup_*.tar.gz
```

## 传输后验证

```bash
# 在新服务器检查文件大小
ls -lh /目标目录/*.tar.gz

# 验证文件完整性（如果传输了 checksums.md5）
md5sum -c checksums.md5

# 测试解压
tar -tzf /目标目录/openim-projects_*.tar.gz | head -5
tar -tzf /目标目录/database_backup_*.tar.gz | head -5
```

## 注意事项

1. **网络稳定性**: 大文件传输建议使用 rsync，支持断点续传
2. **防火墙**: 确保新服务器开放相应端口（SSH: 22, HTTP: 80/8080）
3. **磁盘空间**: 确保新服务器有足够空间（至少 200MB）
4. **权限**: 确保目标目录有写入权限
5. **安全性**: 使用密钥认证而非密码（推荐）

## 快速传输脚本

```bash
#!/bin/bash
# 快速传输脚本 - 修改以下变量
NEW_SERVER="root@新服务器IP"
TARGET_DIR="/backup"

echo "开始传输项目压缩包..."
scp /www/server/server/openim-projects_*.tar.gz ${NEW_SERVER}:${TARGET_DIR}/

echo "开始传输数据库备份包..."
scp /www/server/server/database_backup_*.tar.gz ${NEW_SERVER}:${TARGET_DIR}/

echo "传输完成！"
```
