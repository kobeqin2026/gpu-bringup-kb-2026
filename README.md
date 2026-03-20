# GPU Bring-up 知识库

![Docusaurus](https://img.shields.io/badge/Powered%20by-Docusaurus-3E89FF)
![GPU](https://img.shields.io/badge/GPU-Bring--up-FF6B35)

国产GPU硬件bring-up全流程技术文档和最佳实践指南。本知识库旨在为GPU bring-up工程师提供完整的参考文档，涵盖从硬件验证到软件集成的各个环节。

## 📋 目录结构

本知识库按照GPU bring-up的实际工作流程组织，包含以下17个主要领域：

### 🔌 高速接口 (High-Speed Interfaces)
- **[PCIe](docs/pcie)** - PCI Express 接口配置、调试和性能优化
  - BringUp Key Feature
  - 链路训练
  - 配置空间管理
  - 错误处理机制
  - 性能优化
  - 兼容性测试
- **[HBM](docs/hbm)** - High Bandwidth Memory 配置、测试和优化
  - BringUp Key Feature
  - 堆栈配置
  - PHY训练流程
  - 内存测试方法
  - 功耗和热管理
  - 故障排除指南
- **[UCIe](docs/ucie)** - Universal Chiplet Interconnect Express 配置和验证
  - BringUp Key Feature
  - 物理层配置
  - 协议层配置
  - 链路训练
  - 性能优化
  - 兼容性测试
  - 故障排除指南
- **[Ethernet](docs/ethernet)** - 以太网接口配置和网络功能测试
  - BringUp Key Feature
  - 硬件配置
  - 驱动集成
  - 功能测试
  - 性能验证
  - 兼容性测试
  - 故障排除

### 🖥️ 硬件相关 (Hardware Related)
- **[Board](docs/board)** - 主板设计和硬件规格
  - 硬件规格
  - 电源交付系统
  - 热管理设计
  - 机械设计规范
  - 信号完整性
- **[ATE](docs/ate)** - Automatic Test Equipment 测试流程和配置
- **[JTAG](docs/jtag)** - JTAG调试接口配置和使用指南
- **[DFT](docs/dft)** - Design for Test 相关设计和验证流程
- **[Diag](docs/diag)** - 诊断工具和故障排查流程

### 💾 固件与驱动 (Firmware & Drivers)
- **[Firmware](docs/firmware)** - GPU固件开发、烧录和调试指南
  - 启动序列
  - 内存初始化
  - 电源管理
  - 调试工具和接口
  - 固件更新机制
- **[KMD](docs/kmd)** - Kernel Mode Driver 内核驱动开发和调试指南
  - 驱动初始化
  - 内存管理
  - 命令提交机制
  - 电源管理集成
  - 调试支持
- **[UMD](docs/umd)** - User Mode Driver 用户态驱动开发和API文档

### 🧪 系统集成 (System Integration)
- **[SLT](docs/slt)** - System Level Test 系统级测试流程和配置
- **[PPA](docs/ppa)** - Power, Performance, Area 分析和优化指南
- **[Video](docs/video)** - 视频编解码和处理功能测试指南
- **[SW Model](docs/sw-model)** - 软件模型和仿真环境配置指南
- **[Full Stack](docs/full-stack)** - 全栈集成测试和系统验证流程

## 🚀 快速开始

### 本地开发
```bash
# 安装依赖
npm install

# 启动开发服务器（热重载）
npm start
```
访问 [http://localhost:3000](http://localhost:3000) 查看本地开发版本。

### 构建生产版本
```bash
# 构建静态文件
npm run build

# 本地预览构建结果
npm run serve
```

### 添加新文档
1. 在对应的domain目录下创建新的 `.md` 文件
2. 添加Front Matter（可选）：
   ```markdown
   ---
   sidebar_position: 3
   title: 自定义标题
   ---
   ```
3. 文档会自动出现在侧边栏中

### 目录结构调整
- 修改 `sidebars.js` 文件来自定义侧边栏结构
- 使用 `sidebar_position` 属性控制页面顺序
- 创建 `_category_.json` 文件来定义分类信息

## 🛠️ 技术栈

- **框架**: [Docusaurus v3](https://docusaurus.io/)
- **语言**: Markdown + React
- **主题**: Classic Theme
- **部署**: 静态网站生成器
- **多语言**: 中文（zh-Hans）和英文（en）

## 🤝 贡献指南

欢迎贡献！请遵循以下步骤：

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/your-feature`)
3. 提交你的更改 (`git commit -am 'Add some feature'`)
4. 推送到分支 (`git push origin feature/your-feature`)
5. 创建 Pull Request

### 文档标准
- 使用清晰的技术术语
- 包含实际的测试用例和结果
- 提供可复现的步骤
- 保持格式一致性

## 📞 支持

如有问题或建议，请联系维护团队或提交 Issue。

## 📄 许可证

本项目采用 [MIT License](LICENSE)。

---

**Happy GPU Bring-up!** 🦶