param([string]$ToolsDirectory = (Join-Path $PSScriptRoot '.tools'))
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force $ToolsDirectory | Out-Null
$weka = Join-Path $ToolsDirectory 'weka.jar'
$bounce = Join-Path $ToolsDirectory 'bounce.jar'
if (!(Test-Path $weka)) {
    Invoke-WebRequest 'https://repo.maven.apache.org/maven2/nz/ac/waikato/cms/weka/weka-stable/3.8.6/weka-stable-3.8.6.jar' -OutFile $weka
}
if (!(Test-Path $bounce)) {
    Invoke-WebRequest 'https://repo.maven.apache.org/maven2/nz/ac/waikato/cms/weka/thirdparty/bounce/0.18/bounce-0.18.jar' -OutFile $bounce
}
Push-Location $PSScriptRoot
try {
    New-Item -ItemType Directory -Force results | Out-Null
    & java -cp "$weka;$bounce" weka.associations.Apriori -t data/transactions.arff -Z -U 0.25 -M 0.25 -C 0 -N 10000 -I 2>&1 |
        Out-File -Encoding utf8 results/03_apriori_console.txt
    if ($LASTEXITCODE -ne 0) { throw "WEKA failed with exit code $LASTEXITCODE" }
    Get-Content results/03_apriori_console.txt -TotalCount 14
} finally { Pop-Location }
