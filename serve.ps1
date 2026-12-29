# Tiny static file server for playing the game locally (no installs needed).
# Usage:  powershell -ExecutionPolicy Bypass -File serve.ps1 [-Port 8080] [-NoBrowser]
param([int]$Port = 8179, [switch]$NoBrowser, [switch]$Inspect, [string]$Page = "")
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$types = @{ '.html'='text/html; charset=utf-8'; '.js'='text/javascript'; '.css'='text/css'; '.json'='application/json'; '.png'='image/png'; '.jpg'='image/jpeg'; '.ogg'='audio/ogg'; '.mp3'='audio/mpeg'; '.wav'='audio/wav'; '.gltf'='model/gltf+json'; '.glb'='model/gltf-binary'; '.wasm'='application/wasm'; '.hdr'='application/octet-stream'; '.bin'='application/octet-stream' }
$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add("http://localhost:$Port/")
for($attempt=0;$attempt -lt 20;$attempt++){try{$listener=[System.Net.HttpListener]::new();$listener.Prefixes.Add("http://localhost:$Port/");$listener.Start();break}catch{$Port++}}
if(-not $listener.IsListening){throw "No free localhost port found."}
Write-Host "Serving $root at http://localhost:$Port/  (Ctrl+C to stop)"
if (-not $NoBrowser) { Start-Process ("http://localhost:$Port/" + $(if($Inspect){"?inspect"}else{$Page})) }
try {
  while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    $res = $ctx.Response
    try {
      $rel = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
      if ($rel -eq '') { $rel = 'index.html' }
      $path = [IO.Path]::GetFullPath((Join-Path $root $rel))
      if ($path.StartsWith($root.TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase) -and (Test-Path $path -PathType Leaf)) {
        $bytes = [IO.File]::ReadAllBytes($path)
        $ext = [IO.Path]::GetExtension($path).ToLower()
        $res.ContentType = if ($types[$ext]) { $types[$ext] } else { 'application/octet-stream' }
        $res.Headers.Add('Cache-Control', 'no-cache')
        $res.ContentLength64 = $bytes.Length
        $res.OutputStream.Write($bytes, 0, $bytes.Length)
      } else { $res.StatusCode = 404 }
    } catch { Write-Host "request failed: $_" }
    try { $res.Close() } catch {}
  }
} finally { $listener.Stop() }

