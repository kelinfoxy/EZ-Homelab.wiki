# Troubleshooting

This section contains troubleshooting guides and solutions for common issues with EZ-Homelab.

## Common Issues

- [[troubleshooting/COMMON-ISSUES|Common Issues]] - Solutions for frequently encountered problems

## Quick Fixes

### Service Won't Start
1. Check logs: `docker compose logs service-name`
2. Verify YAML syntax
3. Check file permissions
4. Validate environment variables
5. Ensure dependencies are running

### Permission Errors
- Repository files: Owned by `kelin:kelin`
- Docker socket: Requires docker group membership
- `/opt/stacks/`: Owned by user, some subdirs by containers

### Network Issues
- Check network exists: `docker network ls`
- Inspect network: `docker network inspect traefik-network`
- Test connectivity: `docker compose exec service ping other-service`

## Getting Help

If you encounter issues not covered here:

1. Check the [[Service Documentation]] for your specific service
2. Review the [[Quick Reference]] for common commands
3. Search existing issues on GitHub
4. Create a new issue with detailed information

## Logs and Debugging

### View Service Logs
```bash
# Current logs
docker compose logs -f service-name

# Last 100 lines
docker compose logs --tail=100 service-name

# With timestamps
docker compose logs -f -t service-name
```

### System Diagnostics
```bash
# Check Docker status
sudo systemctl status docker

# View system resources
docker stats

# Check disk space
df -h /opt/stacks
```

---

*This troubleshooting guide is continuously updated. For the latest information, see the [[troubleshooting/COMMON-ISSUES|detailed troubleshooting guide]].*</content>
<parameter name="filePath">c:\Users\kelin\Documents\Apps\GitHub\AI-Homelab\wiki\Troubleshooting.md