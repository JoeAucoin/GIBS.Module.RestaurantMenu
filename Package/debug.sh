#!/usr/bin/env bash
set -e
cd -- "$(dirname -- "$0")"

TargetFramework=${1:?Target framework is required.}
ProjectName=${2:?Project name is required.}

for Project in Client Server Shared; do
    cp -f "../$Project/bin/Debug/$TargetFramework/$ProjectName.$Project.Oqtane.dll" "../../oqtane.framework/Oqtane.Server/bin/Debug/$TargetFramework/"
    cp -f "../$Project/bin/Debug/$TargetFramework/$ProjectName.$Project.Oqtane.pdb" "../../oqtane.framework/Oqtane.Server/bin/Debug/$TargetFramework/"
done
cp -rf ../Server/wwwroot/. "../../oqtane.framework/Oqtane.Server/wwwroot/"