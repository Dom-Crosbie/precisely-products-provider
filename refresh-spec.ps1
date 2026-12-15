# Pulls the OAS from the running API and saves it minified (PactFlow detects minified specs reliably).
param([string]$Url = "http://localhost:9000/swagger/v1/swagger.json")
$out = Join-Path $PSScriptRoot "example-bi-directional-provider-dotnet\swagger.json"
$json = (Invoke-WebRequest $Url -UseBasicParsing).Content | ConvertFrom-Json | ConvertTo-Json -Depth 30 -Compress
[IO.File]::WriteAllText($out, $json + "`n", (New-Object Text.UTF8Encoding($false)))
"Wrote $out"
