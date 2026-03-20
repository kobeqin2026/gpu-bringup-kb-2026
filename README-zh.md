# GPU Bring-up 知识库

![Docusaurus](https://img.shields.io/badge/Powered%20by-Docusaurus-3e81bf?logo=docusaurus)
![License](https://img.shields.io/badge/License-MIT-blue)

国产GPU硬件Bring-up知识库，为GPU验证工程师提供完整的文档体系和最佳实践指南。

## 📚 知识库目录结构

本知识库按照GPU bring-up的实际工作流程组织，包含以下17个主要领域：

### 🔌 高速接口 (High-Speed Interfaces)
- **PCIe** - PCIe链路训练、配置空间、错误处理、性能优化、兼容性测试、BringUp关键功能
- **HBM** - HBM堆栈配置、PHY训练、内存测试、功耗热管理、故障排除、BringUp关键功能  
- **UCIe** - UCIe物理层、协议层、链路训练、性能优化、兼容性测试、故障排除、BringUp关键功能
- **Ethernet** - 以太网硬件配置、驱动集成、功能测试、性能验证、兼容性测试、故障排除、BringUp关键功能

### 🖥️ 硬件相关 (Hardware Related)
- **Board** - 主板硬件规格、电源交付、热管理、机械设计、信号完整性
- **ATE** - 自动测试设备配置和测试流程
- **JTAG** - JTAG调试接口配置和使用指南
- **DFT** - 可测试性设计原则和验证方法
- **Diag** - 诊断工具和故障排查流程

### 💾 固件与驱动 (Firmware & Drivers)
- **Firmware** - 固件启动序列、内存初始化、电源管理、调试工具、更新机制
- **KMD** - 内核模式驱动初始化、内存管理、命令提交、电源管理集成、调试支持
- **UMD** - 用户模式驱动开发和API文档

### 🧪 系统集成 (System Integration)
- **SLT** - 系统级测试流程和配置
- **PPA** - 功耗、性能、面积分析和优化指南
- **Video** - 视频编解码和处理功能测试
- **SW Model** - 软件模型和仿真环境配置
- **Full Stack** - 全栈集成测试和系统验证

## 🚀 快速开始

### 本地开发
```bash
# 安装依赖
npm install

# 启动开发服务器
npm start
```
访问 `http://localhost:3000` 查看本地网站。

### 构建生产版本
```bash
# 构建静态文件
npm run build

# 本地预览构建结果
npm run serve
```

## 📝 贡献指南

### 添加新文档
1. 在对应的domain目录下创建新的Markdown文件
2. 使用Front Matter设置页面标题和侧边栏位置
3. 提交Pull Request

### 目录结构约定
- 文件名使用小写和连字符（如：`bringup-key-feature.md`）
- 每个domain目录包含 `_category_.json` 配置文件
- BringUp关键功能页面放在每个domain的第一位

### 文档格式
- 使用Markdown语法
- 代码块使用适当的语言标识
- 技术术语保持一致性

## 🌐 部署

本项目支持多种部署方式：
- GitHub Pages
- 静态文件服务器
- Docker容器

## 📧 联系

如有问题或建议，请联系维护团队。

---

**版本**: 1.0.0  
**最后更新**: 2026-03-20