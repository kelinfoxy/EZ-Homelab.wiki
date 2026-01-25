# Fix corrupted UTF-8 characters in all .md files
Get-ChildItem -Filter "*.md" | ForEach-Object {
    $content = Get-Content $_.Name -Raw
    if ($content -match "ðŸ") {
        Write-Host "Fixing $($_.Name)..."
        
        # Replace corrupted emoji bytes with correct Unicode
        $content = $content -replace "ðŸš€", "🚀"      # Getting Started
        $content = $content -replace "ðŸ—ï¸", "🏗️"     # Architecture  
        $content = $content -replace "ðŸ""¦", "📦"      # Services
        $content = $content -replace "ðŸ›  ï¸", "🛠️"    # Operations
        $content = $content -replace "ðŸ¤–", "🤖"       # AI
        $content = $content -replace "ðŸ""‹", "📋"      # Additional
        $content = $content -replace "ðŸ""š", "📚"      # External
        $content = $content -replace "ðŸ""–", "📖"      # Quick Links
        $content = $content -replace "ðŸ†˜", "❓"       # Need Help
        $content = $content -replace "ðŸ""Š", "📊"      # Project Status
        $content = $content -replace "ï¿½", "🤖"        # AI section
        $content = $content -replace "ðŸ""œ", "📜"      # License
        
        # Additional patterns for remaining corrupted bytes
        $content = $content -replace "ðŸ""–", "📖"      # Quick Links (alternative)
        $content = $content -replace "ðŸ""Š", "📊"      # Project Status (alternative)
        $content = $content -replace "ðŸ""œ", "📜"      # License (alternative)
        
        # Save with UTF-8 encoding
        $content | Out-File -FilePath $_.Name -Encoding UTF8 -NoNewline
    }
}
