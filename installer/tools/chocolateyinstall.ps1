$toolsDir   = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = 'xpipe'
  fileType      = 'msi'
  url           = 'https://github.com/xpipe-io/xpipe/releases/download/24.12/xpipe-installer-windows-x86_64.msi'
  silentArgs    = "/quiet"
  validExitCodes= @(0)
  softwareName  = 'xpipe*'
  checksum      = '956b3ee92383b707b9fe62f5d206287336eacd2b8e3cfb6aea76c9cd8785e2f7'
  checksumType  = 'sha256'
}

Install-ChocolateyPackage @packageArgs