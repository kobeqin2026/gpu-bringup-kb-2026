# GPU Bring-up 知识库使用指南

## 目录结构
```
gpu-bringup-kb/
├── docs/              # 所有文档源文件（Markdown格式）
│   ├── hardware/      # 硬件规格文档
│   ├── validation/    # 验证流程文档  
│   ├── troubleshooting/ # 故障排查文档
│   ├── performance/   # 性能测试文档
│   └── references/    # 技术参考文档
├── build/             # 生成的静态站点（直接打开 index.html 使用）
├── scripts/           # 自动化脚本
│   └── auto-sync.sh   # 自动同步和构建脚本
└── USAGE.md           # 本使用指南
```

## 使用方法

### 1. 浏览知识库
直接在浏览器中打开：
```
file:///home/admin/openclaw/workspace/gpu-bringup-kb/build/index.html
```

### 2. 添加新文档
- 在对应的 `docs/` 子目录中创建新的 `.md` 文件
- 文件会自动包含在导航菜单中
- 支持 Markdown 语法，包括代码块、表格等

### 3. 自动同步功能
- **实时监控**：系统每5分钟检查一次文档变化
- **自动构建**：检测到变化后自动重新生成静态站点
- **日志记录**：同步日志保存在 `logs/sync.log`

### 4. 手动触发构建
如果需要立即更新，可以运行：
```bash
cd /home/admin/openclaw/workspace/gpu-bringup-kb
./scripts/auto-sync.sh
```

## 注意事项
- 所有文档都存储在本地，无需网络连接
- 建议定期备份整个 `gpu-bringup-kb` 目录
- 如需修改网站配置，编辑 `docusaurus.config.js`