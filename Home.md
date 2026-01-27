# EZ-Homelab Wiki

Welcome to the **EZ-Homelab Wiki** - community-driven guides and examples for deploying and managing a production-ready homelab server with SSO, Reverse Proxy, DuckNS & LetsEncrypt.  

Deploy a secure homelab in Minutes!

[![Docker](https://img.shields.io/badge/docker-%230db7ed.svg?style=flat&logo=docker&logoColor=white)](https://docker.com)
[![Traefik](https://img.shields.io/badge/Traefik-24.0.0-24A1C6)](https://traefik.io)
[![Authelia](https://img.shields.io/badge/Authelia-4.38.0-113155)](https://www.authelia.com)

## 📚 Official Documentation

### 📦 Services & Stacks
- [[services-overview]] - All 50+ available services across 12 stacks
- [[core-stack-readme]] - Essential services (deploy first)
- [[Service-Documentation]] - Individual service guides

### 🏁 Getting Started
- [[getting-started]] - Complete setup and deployment
- [[env-configuration]] - Required settings and tokens
- [[automated-setup]] - One-click deployment process
- [[manual-setup]] - Step-by-step manual installation
- [[post-setup]] - What to do after deployment

### 🏗️ Architecture & Design
- [[how-it-works]] - High-level component overview
- [[how-it-works#Network-Architecture]] - Service communication patterns
- [[how-it-works#Security-Model]] - Authentication and access control
- [[how-it-works#Storage-Strategy]] - Data persistence and organization
- [[docker-guidelines]] - Service management patterns

### 💾 Backup & Recovery
- [[Restic-BackRest-Backup-Guide]] - Comprehensive backup guide

### 🛠️ Operations & Management
- [[quick-reference]] - Command cheat sheet
- [[ports-in-use]] - Complete port mapping reference
- [[ssl-certificates]] - HTTPS and certificate management
- [[proxying-external-hosts]] - Connect non-Docker services
- [[resource-limits-template]] - Performance optimization

### 🤖 AI & Automation
- [[copilot-instructions]] - AI assistant configuration
- [[ai-vscode-setup]] - Development environment
- [[ai-management-prompts]] - Sample AI interactions

### 📋 Reference Materials
- [[Ondemand-Remote-Services]] - Lazy loading configuration
- [[authelia-customization]] - SSO configuration options

### Repository Structure
```
EZ-Homelab/
├── docs/                    # Documentation
├── docker-compose/          # Service definitions
├── config-templates/        # Configuration templates
├── scripts/                 # Deployment scripts
├── .github/                 # GitHub configuration
└── wiki/                    # This wiki (source of truth)
```

## 📞 Support & Community

- **Issues**: [GitHub Issues](https://github.com/kelinfoxy/EZ-Homelab/issues)
- **Discussions**: [GitHub Discussions](https://github.com/kelinfoxy/EZ-Homelab/discussions)
- **Documentation**: This wiki is the primary source of truth

## 📈 Project Status

- **Version**: 0.1.0 (Initial Release)
- **Services**: 50+ services across 12 stacks
- **Architecture**: File-based, AI-manageable
- **Management**: Dockge web UI
- **Security**: Authelia SSO with VPN routing
