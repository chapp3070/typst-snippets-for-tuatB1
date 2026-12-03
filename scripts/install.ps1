# PowerShell installation script for Windows (git not required)
& {
    $ErrorActionPreference = "Stop"

    $repoRawUrl = "https://raw.githubusercontent.com/chapp3070/typst-snippets-for-tuatB1/main"
    $fileName = "typst-snippets-for-tuatB1.code-snippets"
    $fileUrl = "$repoRawUrl/$fileName"

    if (-not $env:APPDATA) {
        throw "APPDATA is not set. Run this script in PowerShell on Windows."
    }
    $targetDir = Join-Path $env:APPDATA "Code\User\snippets"
    $targetFile = Join-Path $targetDir $fileName

    Write-Host "Installing $fileName to $targetDir..." -ForegroundColor Cyan

    $tmpFile = Join-Path ([System.IO.Path]::GetTempPath()) ([System.Guid]::NewGuid().ToString() + ".tmp")

    try {
        Invoke-WebRequest -Uri $fileUrl -OutFile $tmpFile -UseBasicParsing

        $content = [System.IO.File]::ReadAllText($tmpFile, [System.Text.Encoding]::UTF8)
        if (-not $content.Contains('"prefix"')) {
            throw "The downloaded file is not a snippets file: $fileUrl"
        }

        if (-not (Test-Path -LiteralPath $targetDir)) {
            New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
        }
        Copy-Item -LiteralPath $tmpFile -Destination $targetFile -Force

        Write-Host "Successfully installed $fileName!" -ForegroundColor Green

        if (Test-Path -LiteralPath (Join-Path $targetDir "typst.json")) {
            Write-Host "Note: $targetDir\typst.json also exists. If it has the same prefixes, VS Code shows both." -ForegroundColor Yellow
        }
    } finally {
        Remove-Item -LiteralPath $tmpFile -Force -ErrorAction SilentlyContinue
    }
}
