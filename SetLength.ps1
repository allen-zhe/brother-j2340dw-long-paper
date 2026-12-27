param([ValidateSet('Enable','Restore')][string]$Action='Enable')
$ErrorActionPreference='Stop'
try {
    $identity=[Security.Principal.WindowsIdentity]::GetCurrent()
    if (-not ([Security.Principal.WindowsPrincipal]::new($identity)).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        $process=Start-Process -FilePath "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe" -Verb RunAs -WindowStyle Hidden -Wait -PassThru -ArgumentList ('-NoProfile -NonInteractive -ExecutionPolicy Bypass -File "'+$PSCommandPath+'" -Action '+$Action)
        exit $process.ExitCode
    }
    $target='C:\Windows\System32\spool\drivers\x64\3\BRSMJ2340DW20A.DSI'
    $orig='74E0DA33448CE8A9D105203D26C4AAD3BEF5DD0FF8A08B1F505B2F60643FF023'
    $long='C6654E8C1D6220EC8A1B20343E2EF6454EE20155D3FCAEB575B250CA720368BC'
    $from=$orig; $to=$long
    $before='MaxPaperHeight=431800'; $after='MaxPaperHeight=1200000'
    if ($Action -eq 'Restore') { $from,$to=$to,$from; $before,$after=$after,$before }
    if ((Get-PrinterDriver -Name 'Brother MFC-J2340DW Printer').DataFile -ne $target) {exit 10}
    $item=Get-Item -LiteralPath $target
    if ($item.LinkType -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {exit 10}
    $actual=(Get-FileHash -LiteralPath $target).Hash
    if ($actual -eq $to) {exit 0}
    if ($actual -ne $from) {exit 11}
    foreach ($q in (Get-Printer | Where-Object DriverName -eq 'Brother MFC-J2340DW Printer')) {
        if (Get-PrintJob -PrinterName $q.Name) {exit 12}
    }
    # Generate the one-line edit from the installed file. Never install content from the working directory.
    $text=[IO.File]::ReadAllText($target,[Text.Encoding]::ASCII)
    $tmp=$target+'.'+[Guid]::NewGuid().ToString('N')+'.tmp'
    try {
        [IO.File]::WriteAllText($tmp,$text.Replace($before,$after),[Text.Encoding]::ASCII)
        if ((Get-FileHash -LiteralPath $tmp).Hash -ne $to -or (Get-FileHash -LiteralPath $target).Hash -ne $from) {exit 13}
        [IO.File]::Replace($tmp,$target,[System.Management.Automation.Language.NullString]::Value)
        if ((Get-FileHash -LiteralPath $target).Hash -ne $to) {exit 14}
    } finally {
        if ([IO.File]::Exists($tmp)) { [IO.File]::Delete($tmp) }
    }
    exit 0
} catch {
    Write-Warning $_.Exception.Message
    exit 15
}
