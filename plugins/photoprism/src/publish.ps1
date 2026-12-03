$ErrorActionPreference = "Stop"
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture
if ($arch -ne "Arm64") {
  Write-Error "refusing to publish from $arch. The image on the Pi is arm64 and this push would replace it."
  exit 1
}
$root = Split-Path -Parent $PSScriptRoot
$hub = "ghcr.io/riccardograssi/photoprism:hub"
$web = "ghcr.io/riccardograssi/photoprism:hub-web"
docker build -f (Join-Path $root "src\Dockerfile") -t $hub $root
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
docker push $hub
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
docker build -f (Join-Path $root "src\web\Dockerfile") -t $web $root
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
docker push $web
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Output $hub
Write-Output $web
