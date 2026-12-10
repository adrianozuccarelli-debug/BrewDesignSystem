# Genera una página "watch" estática por demo en /d/<slug>.html
# con meta tags Open Graph (título, resumen y miniatura) para que el link
# compartido muestre preview tipo YouTube. Correr tras editar data/demos.json.
#
#   powershell -ExecutionPolicy Bypass -File scripts/gen-demo-pages.ps1
#
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$BASE = 'https://adrianozuccarelli-debug.github.io/BrewDesignSystem/'

$demos = Get-Content (Join-Path $root 'data/demos.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$site  = Get-Content (Join-Path $root 'data/site.json')  -Raw -Encoding UTF8 | ConvertFrom-Json

function HtmlEnc([string]$s) {
  if ($null -eq $s) { return '' }
  $s.Replace('&','&amp;').Replace('<','&lt;').Replace('>','&gt;').Replace('"','&quot;')
}

$tpl = @'
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>__TITLE__ &middot; Demos &middot; Growlat</title>
<meta name="description" content="__SUMMARY__">
<link rel="canonical" href="__URL__">
<meta property="og:type" content="video.other">
<meta property="og:site_name" content="BREW Design System &middot; Growlat">
<meta property="og:title" content="__TITLE__">
<meta property="og:description" content="__SUMMARY__">
__OGIMAGE__
<meta property="og:url" content="__URL__">
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="__TITLE__">
<meta name="twitter:description" content="__SUMMARY__">
__TWIMAGE__
<style>
*{box-sizing:border-box}
body{margin:0;background:#0e1521;color:#e9eef5;font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,Helvetica,Arial,sans-serif}
.wp-head{display:flex;align-items:center;justify-content:space-between;padding:.9rem 1.25rem;border-bottom:1px solid #1e2a3a}
.wp-back{color:#cdd8e6;text-decoration:none;font-weight:600;font-size:.9rem}
.wp-back:hover{color:#fff}
.wp-brand{color:#7d8aa0;font-weight:700;font-size:.8rem;letter-spacing:.02em}
.wp-main{max-width:1000px;margin:0 auto;padding:clamp(1rem,4vw,2.5rem)}
.wp-player{width:100%;aspect-ratio:16/9;background:#000;border-radius:14px;overflow:hidden;box-shadow:0 20px 60px rgba(0,0,0,.5)}
.wp-player iframe{width:100%;height:100%;border:0;display:block}
.wp-meta{margin-top:1.5rem}
.wp-badges{display:flex;gap:.5rem;margin-bottom:.6rem;flex-wrap:wrap}
.wp-badge{font-size:.72rem;font-weight:700;color:#b9c6d9;background:#1a2535;border:1px solid #27374d;border-radius:999px;padding:.2rem .6rem}
.wp-title{font-size:clamp(1.2rem,3vw,1.7rem);font-weight:800;margin:.1rem 0 .5rem;line-height:1.25}
.wp-sum{color:#aab6c8;line-height:1.6;max-width:70ch;margin:.25rem 0 1.1rem}
.wp-actions{display:flex;flex-wrap:wrap;gap:.6rem;align-items:center}
.wp-btn{font:inherit;font-size:.85rem;font-weight:700;cursor:pointer;border-radius:9px;padding:.5rem .9rem;border:1px solid transparent;background:#4f7cff;color:#fff;text-decoration:none}
.wp-btn:hover{filter:brightness(1.08)}
.wp-btn.ok{background:#2fae6a}
.wp-btn-ghost{background:transparent;border-color:#2b3a51;color:#dbe4f0}
.wp-btn-ghost:hover{background:#17212f}
</style>
</head>
<body>
<header class="wp-head">
<a class="wp-back" href="../index.html#/demos">&#8592; Demos de producto</a>
<span class="wp-brand">BREW &middot; Growlat</span>
</header>
<main class="wp-main">
<div class="wp-player"><iframe src="__EMBED__" allow="autoplay; fullscreen; picture-in-picture" allowfullscreen title="__TITLE__"></iframe></div>
<div class="wp-meta">
<div class="wp-badges"><span class="wp-badge">__PLATFORM__</span>__DURBADGE__</div>
<h1 class="wp-title">__TITLE__</h1>
<p class="wp-sum">__SUMMARY__</p>
<div class="wp-actions">
<button type="button" class="wp-btn" id="copyBtn">Copiar link</button>
<a class="wp-btn wp-btn-ghost" href="__OPENURL__" target="_blank" rel="noopener">__OPENLABEL__</a>
__DOC__
</div>
</div>
</main>
<script>
document.getElementById('copyBtn').addEventListener('click',async function(){
var u=location.href.split('#')[0];
try{await navigator.clipboard.writeText(u);}catch(e){var t=document.createElement('textarea');t.value=u;document.body.appendChild(t);t.select();try{document.execCommand('copy');}catch(_){}t.remove();}
var b=this,o=b.textContent;b.textContent='Link copiado!';b.classList.add('ok');setTimeout(function(){b.textContent=o;b.classList.remove('ok');},1800);
});
</script>
</body>
</html>
'@

$outDir = Join-Path $root 'd'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$utf8 = New-Object System.Text.UTF8Encoding $false
$count = 0

foreach ($x in $demos.demos) {
  $slug = if ($x.slug) { $x.slug } else { ($x.title -replace '[^a-zA-Z0-9]+','-').Trim('-').ToLower() }
  $isLoom = [bool]$x.loomId
  if ($isLoom) {
    $embed = "https://www.loom.com/embed/$($x.loomId)"
    $openUrl = "https://www.loom.com/share/$($x.loomId)"
    $openLabel = 'Abrir en Loom'
  } else {
    $embed = "https://drive.google.com/file/d/$($x.driveId)/preview"
    $openUrl = "https://drive.google.com/file/d/$($x.driveId)/view"
    $openLabel = 'Abrir en Drive'
  }
  $platName = if ($site.platforms.$($x.platform)) { $site.platforms.$($x.platform).name } else { $x.platform }
  $url = "$BASE" + "d/$slug.html"

  if ($x.thumb) {
    $og = ($x.thumb -replace 'sz=w\d+','sz=w1200')
    $ogImage = '<meta property="og:image" content="' + (HtmlEnc $og) + '">'
    $twImage = '<meta name="twitter:image" content="' + (HtmlEnc $og) + '">'
  } else { $ogImage = ''; $twImage = '' }

  $durBadge = if ($x.duration) { '<span class="wp-badge">&#9201; ' + (HtmlEnc $x.duration) + '</span>' } else { '' }
  $doc = if ($x.docUrl) {
    $lbl = if ($x.docLabel) { $x.docLabel } else { 'Documentacion' }
    '<a class="wp-btn wp-btn-ghost" href="' + (HtmlEnc $x.docUrl) + '" target="_blank" rel="noopener">' + (HtmlEnc $lbl) + '</a>'
  } else { '' }

  $html = $tpl.
    Replace('__TITLE__',    (HtmlEnc $x.title)).
    Replace('__SUMMARY__',  (HtmlEnc ($x.summary))).
    Replace('__URL__',      (HtmlEnc $url)).
    Replace('__OGIMAGE__',  $ogImage).
    Replace('__TWIMAGE__',  $twImage).
    Replace('__EMBED__',    (HtmlEnc $embed)).
    Replace('__PLATFORM__', (HtmlEnc $platName)).
    Replace('__DURBADGE__', $durBadge).
    Replace('__OPENURL__',  (HtmlEnc $openUrl)).
    Replace('__OPENLABEL__',(HtmlEnc $openLabel)).
    Replace('__DOC__',      $doc)

  $path = Join-Path $outDir "$slug.html"
  [System.IO.File]::WriteAllText($path, $html, $utf8)
  Write-Host "  d/$slug.html"
  $count++
}
Write-Host "OK - $count pagina(s) watch generada(s)."
