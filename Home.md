# EZ-Homelab Wiki

Welcome to the **EZ-Homelab Wiki** - community-driven guides and examples for deploying and managing a production-ready homelab server with SSO, Reverse Proxy, DuckNS & LetsEncrypt.  

Deploy a secure homelab in Minutes!

[![Docker](https://img.shields.io/badge/docker-%230db7ed.svg?style=flat&logo=docker&logoColor=white)](https://docker.com)
[![Traefik](https://img.shields.io/badge/Traefik-24.0.0-24A1C6)](https://traefik.io)
[![Authelia](https://img.shields.io/badge/Authelia-4.38.0-113155)](https://www.authelia.com)

## 📖 Wiki Overview

This wiki contains **community-contributed content**, examples, and user experiences for the EZ-Homelab project. For official documentation, setup guides, and technical references, see the [main repository docs](https://github.com/kelinfoxy/EZ-Homelab/tree/main/docs).

### 🎯 Key Features

- **Production-Ready**: Automated SSL, SSO authentication, and VPN routing
- **AI-Manageable**: File-based architecture designed for AI assistance
- **Comprehensive**: 50+ services across 12 stacks
- **Secure by Default**: Authelia SSO protection with bypass options
- **Easy Management**: Dockge web UI for visual stack management

### 🏗️ Architecture Overview

The EZ-Homelab uses docker compose stacks:

1. **Core Stack** (Deploy First)

   >Deploy on only 1 server in your homelab

   - DuckDNS: Dynamic DNS with wildcard SSL
   - Traefik: Reverse proxy with automatic HTTPS
   - Authelia: Single Sign-On authentication
   - Sablier: Lazy loading for resource efficiency

2. **Service Stacks**
   - Infrastructure: Management and monitoring tools
   - Dashboards: Homepage and Homarr interfaces
   - Media: Plex, Jellyfin, and automation tools
   - Productivity: Nextcloud, Gitea, documentation tools
   - Home Assistant: with popular addons
   - Monitoring: Grafana, Prometheus, alerting
   - Transcoders: Tdarr, Unmanic for media processing
   - Wikis: DokuWiki, BookStack, MediaWiki platforms
   - Utilities: Backup, security, and development tools
   - VPN: Gluetun and downloaders

## 📚 Official Documentation

For authoritative guides and technical documentation, visit the [main repository docs](https://github.com/kelinfoxy/EZ-Homelab/tree/main/docs):

- [Getting Started Guide](https://github.com/kelinfoxy/EZ-Homelab/blob/main/docs/getting-started.md)
- [Docker Guidelines](https://github.com/kelinfoxy/EZ-Homelab/blob/main/docs/docker-guidelines.md)
- [Services Overview](https://github.com/kelinfoxy/EZ-Homelab/blob/main/docs/services-overview.md)
- [Proxying External Hosts](https://github.com/kelinfoxy/EZ-Homelab/blob/main/docs/proxying-external-hosts.md)
- [Quick Reference](https://github.com/kelinfoxy/EZ-Homelab/blob/main/docs/quick-reference.md)

## 🌐 Community Content

This section contains user-contributed guides, custom configurations, and real-world examples. Help improve this wiki by adding your experiences!

- [Community Examples](community-examples.md) (placeholder - add your content)
- [Troubleshooting Tips](troubleshooting-tips.md) (placeholder)
- [Advanced Setups](advanced-setups.md) (placeholder)

### 🎯 Key Features

- **Production-Ready**: Automated SSL, SSO authentication, and VPN routing
- **AI-Manageable**: File-based architecture designed for AI assistance
- **Comprehensive**: 50+ services across 12 stacks
- **Secure by Default**: Authelia SSO protection with bypass options
- **Easy Management**: Dockge web UI for visual stack management

### 🏗️ Architecture Overview

The EZ-Homelab uses docker compsoe stacks:

1. **Core Stack** (Deploy First)

   >Deploy on only 1 server in your homelab

   - DuckDNS: Dynamic DNS with wildcard SSL
   - Traefik: Reverse proxy with automatic HTTPS
   - Authelia: Single Sign-On authentication
   - Sablier: Lazy loading for resource efficiency

2. **Service Stacks**
   - Infrastructure: Management and monitoring tools
   - Dashboards: Homepage and Homarr interfaces
   - Media: Plex, Jellyfin, and automation tools
   - Productivity: Nextcloud, Gitea, documentation tools
   - Home Assistant: with popular addons
   - Monitoring: Grafana, Prometheus, alerting
   - Transcoders: Tdarr, Unmanic for media processing
   - Wikis: DokuWiki, BookStack, MediaWiki platforms
   - Utilities: Backup, security, and development tools
   - VPN: Gluetun and downloaders

## 🚀 Quick Start

### Prerequisites
- Fresh Debian/Ubuntu server (or existing system)
- Root/sudo access
- Internet connection
- VS Code with GitHub Copilot (recommended)

### Automated Deployment

   >See [[env-configuration]] for details  

```bash
git clone https://github.com/kelinfoxy/EZ-Homelab.git
cd EZ-Homelab
cp .env.example .env
nano .env  # Configure your domain and tokens
sudo ./scripts/ez-homelab.sh
```

**Access your homelab:**
- **Dockge**: `https://dockge.yourdomain.duckdns.org` (primary management)
- **Homepage**: `https://homepage.yourdomain.duckdns.org` (service dashboard)
- **Authelia**: `https://auth.yourdomain.duckdns.org` (SSO login)

## 📚 Documentation Structure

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

### 📦 Services & Stacks
- [[services-overview]] - All 50+ available services across 12 stacks
- [[core-stack-readme]] - Essential services (deploy first)
- [[Service-Documentation]] - Individual service guides

### 🛠️ Operations & Management
- [[quick-reference]] - Command cheat sheet
- [[ports-in-use]] - Complete port mapping reference
- [[troubleshooting/COMMON-ISSUES]] - Common issues and solutions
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

## 🔧 Development & Contribution

### For Contributors
- [[copilot-instructions]] - AI assistant configuration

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

- **Version**: 1.0.0 (Production Ready)
- **Services**: 50+ services across 12 stacks
- **Architecture**: File-based, AI-manageable
- **Management**: Dockge web UI
- **Security**: Authelia SSO with VPN routing

---

*This wiki is automatically maintained and serves as the single source of truth for the EZ-Homelab project. All information is kept current with the latest documentation.*</content>
<parameter name="filePath">c:\Users\kelin\Documents\Apps\GitHub\AI-Homelab\wiki\Home.md