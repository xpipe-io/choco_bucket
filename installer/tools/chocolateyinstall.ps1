$toolsDir   = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = 'xpipe'
  fileType      = 'msi'
  url           = 'https://github.com/xpipe-io/xpipe/releases/download/25.4/xpipe-installer-windows-x86_64.msi'
  silentArgs    = "/quiet"
  validExitCodes= @(0)
  softwareName  = 'xpipe*'
  checksum      = '066ee2e24959ff6fdd7aa617ab478aab526355f706e3d9a4dda4c6ac4eb9ebda'
  checksumType  = 'sha256'
}

Install-ChocolateyPackage @packageArgs