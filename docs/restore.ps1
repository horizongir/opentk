Set-StrictMode -Version 3.0
$ErrorActionPreference = 'Stop'

$packages = [ordered]@{
    'OpenTK' = '3.3.2'
    'OpenTK.GLControl' = '3.1.0'
}
$packagesPath = "$PSScriptRoot/../artifacts/docs/packages"

New-Item $packagesPath -ItemType Directory -Force | Out-Null
foreach ($package in $packages.GetEnumerator()) {
    $id = $package.Key.ToLowerInvariant()
    $version = $package.Value
    $archivePath = "$packagesPath/$id.$version.zip"
    Invoke-WebRequest "https://api.nuget.org/v3-flatcontainer/$id/$version/$id.$version.nupkg" -OutFile $archivePath
    Expand-Archive $archivePath -DestinationPath "$packagesPath/$id" -Force
}
