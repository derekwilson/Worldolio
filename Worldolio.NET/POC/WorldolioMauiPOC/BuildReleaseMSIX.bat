rem needed for build task to get timestamps
set MSBUILDENABLEALLPROPERTYFUNCTIONS=1
dotnet clean --configuration Release
dotnet publish -c Release -f net10.0-windows10.0.19041.0 /p:GenerateAppxPackageOnBuild=true
rem copy bin\Release\net10.0-windows10.0.19041.0\win10-x64\AppPackages\WorldolioMauiPOC_0.0.26.3_Test\Worldolio*.MSIX ..\..\..\Support\CurrentBuild\Windows
rem we cannot do wildcard copy but we can do a wildcard cd, but we need to ensure there is only one dir by doing a clean above
rem pushd bin\Release\net10.0-windows10.0.19041.0\win10-x64\AppPackages\Worldolio*
rem copy Worldolio*.MSIX ..\..\..\..\..\..\..\..\..\Support\CurrentBuild\Windows
rem popd
rem but this is better
rem FOR /d %%d in (bin\Release\net10.0-windows10.0.19041.0\win-x64\AppPackages\Worldolio*) DO (
rem    copy %%d\Worldolio*.MSIX ..\..\..\Support\CurrentBuild\Windows
rem )
D:\Data\Code\Worldolio\Worldolio.NET\POC\WorldolioMauiPOC\bin\x64\Release\net10.0-windows10.0.19041.0\win-x64\WorldolioMauiPOC_0.0.62.3_x64.msix
copy bin\Release\net10.0-windows10.0.19041.0\win-x64\*_x64.msix ..\..\..\Support\CurrentBuild\Windows
set MSBUILDENABLEALLPROPERTYFUNCTIONS=0
pause