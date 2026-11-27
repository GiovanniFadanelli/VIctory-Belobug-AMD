# One run of the fixed route (perf-engineer-report.md, "Measurement definition"): the BM-v1 save
# restored, then scripts\bench.ps1 with the fixed settings. Arms add switches with -More.
#   scripts\bench-bm.ps1 -Label base -Run 1
param(
    [string]$Label = 'run',
    [int]$Run = 1,
    [hashtable]$More = @{},
    [string]$CaptureFrames = '',
    [int]$Seconds = 240,
    [switch]$Shots,
    [string]$Keys = '20:Enter,26:Enter',
    [double]$From = 120,
    [double]$To = 220,
    [string]$Victory = ''
)
$data = 'D:\My Project\victory-data'
$saves = Join-Path $data 'perf-data\7952987A\saves'
if (Test-Path $saves) { Remove-Item -Recurse -Force $saves }
Copy-Item -Recurse (Join-Path $data 'bm-v1-save\saves') $saves
$settings = @{
    VICTORY_FRAME_INTERVAL_MS = '16.667'; VICTORY_SKIP_MOVIES = 'end'
}
# Picture checks only (-Shots): every 8th world frame saved, which costs the submitting thread ~10 %.
if ($Shots) { $settings.VICTORY_CAPTURE_WORLD = '1'; $settings.VICTORY_CAPTURE_WORLD_ALSO = '300,1500,2500'; if (-not $CaptureFrames) { $CaptureFrames = '1' } }
foreach ($k in $More.Keys) { $settings[$k] = $More[$k] }
& (Join-Path $PSScriptRoot 'bench.ps1') -Exe 'D:\My Project\School ADVANCED test on claude\game_scarlett_master.exe' `
    -Label $Label -Run $Run -Seconds $Seconds -CaptureFrames $CaptureFrames -Keys $Keys -From $From -To $To -Victory $Victory -More $settings
