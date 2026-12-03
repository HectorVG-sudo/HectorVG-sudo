# Comprueba si este PC puede ejecutar una IA portatil desde USB
Write-Host "`n=== Funcionara la IA portatil aqui? ===" -ForegroundColor Cyan
$os = Get-CimInstance Win32_OperatingSystem
"Windows:      $($os.Caption) ($($os.OSArchitecture))"
"RAM:          $([math]::Round($os.TotalVisibleMemorySize/1MB,1)) GB"
"CPU:          $((Get-CimInstance Win32_Processor | Select -First 1).Name)"
Get-CimInstance Win32_VideoController | % { "GPU:          $($_.Name)" }
try {
  Add-Type -Name P -Namespace W -MemberDefinition '[DllImport("kernel32.dll")] public static extern bool IsProcessorFeaturePresent(uint f);'
  "AVX2:         $([W.P]::IsProcessorFeaturePresent(40))"
} catch { "AVX2:         no se pudo comprobar" }
"PowerShell:   $($ExecutionContext.SessionState.LanguageMode)"
$usb = (Get-ItemProperty HKLM:\SYSTEM\CurrentControlSet\Services\USBSTOR -EA 0).Start
"USB (pendrive): $(if($usb -eq 4){'BLOQUEADO'}else{'permitido'})"
foreach ($r in 'HKLM:','HKCU:') {
  $k = "$r\SOFTWARE\Policies\Microsoft\Windows\RemovableStorageDevices"
  if (Test-Path $k) { Get-ChildItem $k -Recurse | % { "Politica USB: $($_.Name) -> $($_.Property -join ', ')" } }
}
try {
  $n = (Get-AppLockerPolicy -Effective -EA Stop).RuleCollections | % { $_.Count } | Measure -Sum
  "AppLocker:    $(if($n.Sum -gt 0){"ACTIVO ($($n.Sum) reglas)"}else{'no'})"
} catch { "AppLocker:    no se pudo comprobar" }
"Restricciones de software (SRP): $(if(Test-Path HKLM:\SOFTWARE\Policies\Microsoft\Windows\Safer\CodeIdentifiers){'SI'}else{'no'})"
