$toolsDir   = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = 'xpipe'
  fileType      = 'msi'
  url           = 'https://github.com/xpipe-io/xpipe/releases/download/24.15/xpipe-installer-windows-x86_64.msi'
  silentArgs    = "/quiet"
  validExitCodes= @(0)
  softwareName  = 'xpipe*'
  checksum      = 'a1e5bda620f29978ae67da269bcd5fc424375eb118ac57d3056a5d5b1a3ce242'
  checksumType  = 'sha256'
}

Install-ChocolateyPackage @packageArgs