$toolsDir   = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = 'xpipe'
  fileType      = 'msi'
  url           = 'https://github.com/xpipe-io/xpipe/releases/download/25.2/xpipe-installer-windows-x86_64.msi'
  silentArgs    = "/quiet"
  validExitCodes= @(0)
  softwareName  = 'xpipe*'
  checksum      = 'dcdcaa6fe4020b0ae3c80f80b81ac48d820a6e3a453272f31bf7e6d89337085f'
  checksumType  = 'sha256'
}

Install-ChocolateyPackage @packageArgs