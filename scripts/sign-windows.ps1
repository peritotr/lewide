# Signs one Windows file through SSL.com's eSigner cloud key. Tauri calls it as
# its bundle.windows.signCommand for every file it signs; the release workflow
# sets that command and the variables below only when the eSigner secrets exist.
param(
    [Parameter(Mandatory = $true)][string]$File
)

$ErrorActionPreference = "Stop"

foreach ($name in "CODESIGNTOOL_DIR", "ES_USERNAME", "ES_PASSWORD", "ES_CREDENTIAL_ID", "ES_TOTP_SECRET") {
    if (-not [Environment]::GetEnvironmentVariable($name)) { throw "$name is not set" }
}

$path = (Resolve-Path -LiteralPath $File).Path

# CodeSignTool finds its own files relative to the folder it runs in.
Push-Location $env:CODESIGNTOOL_DIR
try {
    & .\CodeSignTool.bat sign `
        "-username=$env:ES_USERNAME" `
        "-password=$env:ES_PASSWORD" `
        "-credential_id=$env:ES_CREDENTIAL_ID" `
        "-totp_secret=$env:ES_TOTP_SECRET" `
        "-input_file_path=$path" `
        -override
    $code = $LASTEXITCODE
} finally {
    Pop-Location
}

# CodeSignTool can report an error and still exit with 0, so the signature
# itself is checked.
$signature = Get-AuthenticodeSignature -FilePath $path
if ($code -ne 0 -or $signature.Status -ne "Valid") {
    throw "Signing $path failed (exit code $code, signature $($signature.Status))"
}
Write-Output "Signed $path"
