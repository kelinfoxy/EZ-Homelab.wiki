# Fix remaining broken links
$files = Get-ChildItem -Filter "*.md" -Recurse

$replacements = @{
    "Getting Started Guide" = "Getting-Started-Guide"
    "Environment Configuration" = "Environment-Configuration" 
    "Automated Setup" = "Automated-Setup"
    "Manual Setup" = "Manual-Setup"
    "Post-Setup Guide" = "Post-Setup-Guide"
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

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    
    foreach ($key in $replacements.Keys) {
        $value = $replacements[$key]
        $content = $content -replace "\[\[$key\]\]", "[[$value]]"
    }
    
    $content | Out-File $file.FullName -Encoding UTF8 -NoNewline
}

Write-Host "All remaining broken links fixed!"
