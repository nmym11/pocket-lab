$port = 5173
$root = Join-Path $PSScriptRoot "dist"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Start()

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  Pocket Lab 口袋实验室" -ForegroundColor Cyan
Write-Host "  Server: http://localhost:$port" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan

Start-Process "http://localhost:$port/"

$mime = @{
    ".html" = "text/html; charset=utf-8"
    ".js"   = "application/javascript"
    ".css"  = "text/css; charset=utf-8"
    ".png"  = "image/png"
    ".svg"  = "image/svg+xml"
    ".json" = "application/json"
    ".ico"  = "image/x-icon"
    ".woff2"= "font/woff2"
}

while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    $req = $ctx.Request
    $res = $ctx.Response
    $path = $req.Url.AbsolutePath.TrimStart("/")
    if ($path -eq "") { $path = "index.html" }
    $file = [System.IO.Path]::Combine($root, $path.Replace("/", "\"))
    if (-not [System.IO.File]::Exists($file)) {
        $file = [System.IO.Path]::Combine($root, "index.html")
    }
    try {
        $bytes = [System.IO.File]::ReadAllBytes($file)
        $ext = [System.IO.Path]::GetExtension($file)
        if ($mime.ContainsKey($ext)) {
            $res.ContentType = $mime[$ext]
        }
        $res.OutputStream.Write($bytes, 0, $bytes.Length)
    } catch { $res.StatusCode = 500 }
    $res.Close()
}