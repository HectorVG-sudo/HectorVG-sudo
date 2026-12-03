# Muestra las reglas de Restriccion de Software (SRP)
$s = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Safer\CodeIdentifiers'
Write-Host "`n=== Reglas SRP ===" -ForegroundColor Cyan
$p = Get-ItemProperty $s -EA 0
"Nivel por defecto: $($p.DefaultLevel)   (262144 = todo permitido, 0 = todo bloqueado)"
"Tipos de archivo vigilados: $($p.ExecutableTypes -join ', ')"
$reglas = Get-ChildItem $s -Recurse -EA 0 | Where-Object { $_.Property -contains 'ItemData' }
if (-not $reglas) { "Reglas: ninguna  -> no bloquea nada concreto" }
foreach ($r in $reglas) {
  $nivel = $r.PSParentPath.Split('\')[-2]
  $txt = if ($nivel -eq '0') { 'BLOQUEADO' } elseif ($nivel -eq '262144') { 'permitido' } else { "nivel $nivel" }
  "$txt -> $((Get-ItemProperty $r.PSPath).ItemData)"
}
