# _SANDBOX\arbo.ps1 - genere arbo.txt (dossier parent de _SANDBOX) avec la date de modification.
# Colonnes : nom, date de modification, taille en Ko.
# Exclusions : dossier storage\tiles (et son contenu) ; sous-dossiers de storage\clients\<id> (on ne garde que les dossiers id).
$ErrorActionPreference = 'Stop'
$root   = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$out    = Join-Path $PSScriptRoot 'arbo.txt'
$ignore = @('.git','node_modules','__pycache__','.idea')
$dir  = [char]::ConvertFromUtf32(0x1F4C1)
$file = [char]::ConvertFromUtf32(0x1F4C4)
$col  = 58   # colonne de la date
$sb   = New-Object System.Text.StringBuilder

function Add-Line($indent, $icon, $item) {
    $left = $indent + $icon + ' ' + $item.Name
    $pad  = [Math]::Max(2, $col - $left.Length)
    $date = $item.LastWriteTime.ToString('yyyy-MM-dd HH:mm')
    # Taille en Ko (fichiers seulement, arrondi au Ko superieur ; vide pour les dossiers)
    $size = ''
    if (-not $item.PSIsContainer) {
        $size = ([int64][Math]::Ceiling($item.Length / 1024)).ToString() + ' Ko'
    }
    [void]$sb.AppendLine($left + (' ' * $pad) + $date + '  ' + $size.PadLeft(10))
}

function Walk($path, $depth) {
    $rel = $path.Substring($root.Length).TrimStart('\').ToLower()
    # storage\tiles : ni le dossier ni son contenu ne sont listés
    if ($rel -eq 'storage\tiles') { return }
    $items = Get-ChildItem -LiteralPath $path -Force |
             Where-Object { $ignore -notcontains $_.Name } |
             Where-Object { -not ($rel -eq 'storage' -and $_.Name -ieq 'tiles') } |
             Sort-Object Name
    # storage\clients\<id> : uniquement les dossiers id (pas de sous-dossiers/fichiers)
    if ($rel -match '^storage\\clients\\[^\\]+$') { return }
    $indent = '  ' * $depth
    foreach ($it in $items) {
        if ($it.PSIsContainer) {
            Add-Line $indent $dir $it
            if (-not ($it.Attributes -band [IO.FileAttributes]::ReparsePoint)) { Walk $it.FullName ($depth + 1) }
        } else {
            Add-Line $indent $file $it
        }
    }
}

[void]$sb.AppendLine("Arborescence du dossier : $root")
Walk $root 0
[IO.File]::WriteAllText($out, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
Write-Host "OK : $out"
