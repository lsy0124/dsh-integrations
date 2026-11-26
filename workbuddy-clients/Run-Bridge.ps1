$ErrorActionPreference='Continue'
$taskRuntime=Join-Path $PSScriptRoot 'runtime'
New-Item -ItemType Directory -Path $taskRuntime -Force|Out-Null
Set-Location -LiteralPath $PSScriptRoot
$taskNode='C:\Program Files\nodejs\node.exe'
if(!$taskNode){ throw 'node.exe not found' }
$taskMaxAttempts=60
$taskAttempt=0
while($taskAttempt -lt $taskMaxAttempts){
    $taskAttempt++
    "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] attempt $taskAttempt" | Out-File (Join-Path $taskRuntime 'stderr.log') -Append -Encoding utf8
    & $taskNode (Join-Path $PSScriptRoot 'server.mjs') 1>> (Join-Path $taskRuntime 'stdout.log') 2>> (Join-Path $taskRuntime 'stderr.log')
    "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] exited code=$LASTEXITCODE, retrying in 30s" | Out-File (Join-Path $taskRuntime 'stderr.log') -Append -Encoding utf8
    Start-Sleep -Seconds 30
}