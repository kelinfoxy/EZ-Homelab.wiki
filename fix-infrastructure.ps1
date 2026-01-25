$content = Get-Content -Path Infrastructure-Services.md -Raw
$content = $content -replace "ðŸ³", "🔧"      # Management tools
$content = $content -replace "ðŸ›¡ï¸", "🔒"    # Security/Auth
$content = $content -replace "ðŸ‘ï¸", "👷"     # Operations
$content = $content -replace "ðŸ”„", "🔄"     # Automation
$content = $content -replace "ðŸ”Œ", "🔌"     # Docker proxy
$content | Out-File -FilePath Infrastructure-Services.md -Encoding UTF8 -NoNewline
