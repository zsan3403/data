# OpenIM 备份数据仓库

本仓库包含 OpenIM 服务器的备份文件和传输工具。

## 📦 文件说明

### 备份文件
- `database_backup_20251128_185705.tar.gz.part*` - 数据库备份包（已分割）
  - 包含 MySQL、MongoDB、Redis 的完整备份
  - 需要合并后使用（见下方说明）

### 工具文件
- `backup_checksums.md5` - 文件校验和
- `transfer_guide.md` - 详细传输指南
- `quick_transfer.sh` - 快速传输脚本
- `split_backup.sh` - 文件分割脚本
- `合并备份文件说明.txt` - 合并分割文件的说明

## 🔧 使用方法

### 1. 下载文件
```bash
git clone https://github.com/zsan3403/data.git
cd data
```

### 2. 合并备份文件
```bash
cat database_backup_20251128_185705.tar.gz.part* > database_backup_20251128_185705.tar.gz
```

### 3. 验证文件完整性
```bash
md5sum -c backup_checksums.md5
```

### 4. 解压备份
```bash
tar -xzf database_backup_20251128_185705.tar.gz
```

## 📖 详细说明

请查看 `transfer_guide.md` 和 `合并备份文件说明.txt` 获取更多信息。

## ⚠️ 注意事项

- 备份文件包含敏感数据，请妥善保管
- 合并文件时确保所有 part 文件都在同一目录
- 恢复数据库前请先备份当前数据
