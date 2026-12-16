$toolsDir   = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = 'xpipe'
  fileType      = 'msi'
  url           = 'https://github.com/xpipe-io/xpipe/releases/download/25.3/xpipe-installer-windows-x86_64.msi'
  silentArgs    = "/quiet"
  validExitCodes= @(0)
  softwareName  = 'xpipe*'
  checksum      = 'da2fe6de2512e7fa8c5e9481e12dbf3410933c4fc86279d9f1037c0c6071ab9d'
  checksumType  = 'sha256'
}

Install-ChocolateyPackage @packageArgs