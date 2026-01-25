# PowerShell script to fix broken wiki links
$mapping = @{
    "Getting Started Guide" = "Getting-Started-Guide"
    "Environment Configuration" = "Environment-Configuration"
    "Automated Setup" = "Automated-Setup"
    "Manual Setup" = "Manual-Setup"
    "Post Setup Guide" = "Post-Setup-Guide"
    "AI Management Guide" = "AI-Management-Guide"
    "System Architecture" = "System-Architecture"
    "Docker Guidelines" = "Docker-Guidelines"
    "Ports in Use" = "Ports-in-Use"
    "Services Overview" = "Services-Overview"
    "Core Infrastructure" = "Core-Infrastructure"
    "Infrastructure Services" = "Infrastructure-Services"
    "Service Documentation" = "Service-Documentation"
    "Quick Reference" = "Quick-Reference"
    "Backup Strategy" = "Backup-Strategy"
    "SSL Certificates" = "SSL-Certificates"
    "Proxying External Hosts" = "Proxying-External-Hosts"
    "Resource Limits Template" = "Resource-Limits-Template"
    "Copilot Instructions" = "Copilot-Instructions"
    "AI VS Code Setup" = "AI-VS-Code-Setup"
    "AI Management Prompts" = "AI-Management-Prompts"
    "How It Works" = "How-It-Works"
    "On-Demand-Remote-Services" = "On-Demand-Remote-Services"
    "Authelia Customization" = "Authelia-Customization"
    "Core Stack README" = "Core-Stack-README"
    "Troubleshooting" = "troubleshooting/COMMON-ISSUES"
}

# Get all markdown files
$files = Get-ChildItem -Filter "*.md" -Recurse

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    
    # Fix wiki links [[Display Name]] to [[Correct-Filename]]
    foreach ($key in $mapping.Keys) {
        $correctName = $mapping[$key]
        $pattern = "\[[$key\]\]"
        $replacement = "[[$correctName]]"
        $content = $content -replace [regex]::Escape($pattern), $replacement
    }
    
    # Write back the fixed content
    $content | Out-File $file.FullName -Encoding UTF8
    Write-Host "Fixed links in $($file.Name)"
}

Write-Host "All wiki links have been fixed!"
