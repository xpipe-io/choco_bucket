$toolsDir   = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = 'xpipe'
  fileType      = 'msi'
  url           = 'https://github.com/xpipe-io/xpipe/releases/download/25.0/xpipe-installer-windows-x86_64.msi'
  silentArgs    = "/quiet"
  validExitCodes= @(0)
  softwareName  = 'xpipe*'
  checksum      = '43ce2a88e3e6270c6631f4c7f8d52c06caaa665a3a64dcd128918eb0c10bf984'
  checksumType  = 'sha256'
}

Install-ChocolateyPackage @packageArgs