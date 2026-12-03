#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cd "$script_dir"

TargetFramework=${1:?Target framework is required}
ProjectName=${2:?Project name is required}
PackageVersion=${3:?Package version is required}

rm -f -- "${ProjectName}".*.nupkg
"../../oqtane.framework/Oqtane.Package/nuget.exe" pack "${ProjectName}.nuspec" -Version "$PackageVersion" -Properties "targetframework=$TargetFramework;projectname=$ProjectName" -OutputDirectory "$script_dir"
cp -f "$ProjectName.$PackageVersion.nupkg" "../../oqtane.framework/Oqtane.Server/Packages/"