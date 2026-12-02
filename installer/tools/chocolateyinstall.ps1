$toolsDir   = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = 'xpipe'
  fileType      = 'msi'
  url           = 'https://github.com/xpipe-io/xpipe/releases/download/24.14/xpipe-installer-windows-x86_64.msi'
  silentArgs    = "/quiet"
  validExitCodes= @(0)
  softwareName  = 'xpipe*'
  checksum      = '2bb3d9246fc5431488a415c4487407f4cf1106260e5c5a1fbe83d2889e57d5e1'
  checksumType  = 'sha256'
}

Install-ChocolateyPackage @packageArgs