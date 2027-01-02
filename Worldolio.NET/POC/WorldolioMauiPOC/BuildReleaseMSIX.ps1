# to get around this warning
# D:\Nuget\microsoft.windows.sdk.buildtools.msix\1.7.20250829.1\build\Microsoft.Windows.SDK.BuildTools.MSIX.Packaging.targets(3015,5): warning Path to `mspdbcmf.exe` could not be found. A symbols package will not be generated. Review https://aka.ms/windowsappsdkdocs and ensure that all prerequisites for Windows App SDK development have been installed.
# see
# https://github.com/microsoft/WindowsAppSDK/issues/2963

Function Find-mspdbcmf {
    [string]$VisualStudioPath = . 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe' -prerelease -latest -property resolvedInstallationPath -products *

    [string]$BasePath = [System.IO.Path]::Combine($VisualStudioPath, 'VC', 'Tools', 'MSVC')

    # Get all subdirectories under the base path
    [System.String[]]$VersionDirs = [System.IO.Directory]::GetDirectories($BasePath)

    # Initialize the highest version with a minimal version value.
    [System.Version]$HighestVersion = [System.Version]::New('0.0.0.0')
    [System.String]$HighestVersionFolder = $null

    # Loop through each directory to find the highest version folder.
    foreach ($Dir in $VersionDirs) {
        # Extract the folder name
        [System.String]$FolderName = [System.IO.Path]::GetFileName($Dir)
        [System.Version]$CurrentVersion = $null
        # Try parsing the folder name as a Version.
        if ([System.Version]::TryParse($FolderName, [ref] $CurrentVersion)) {
            # Compare versions
            if ($CurrentVersion.CompareTo($HighestVersion) -gt 0) {
                $HighestVersion = $CurrentVersion
                $HighestVersionFolder = $FolderName
            }
        }
    }

    # If no valid version folder is found
    if (!$HighestVersionFolder) {
        throw [System.IO.DirectoryNotFoundException]::New("No valid version directories found in $BasePath")
    }

    # Combine the base path, the highest version folder, the architecture folder, and the file name.
    [System.String]$mspdbcmfPath = [System.IO.Path]::Combine($BasePath, $HighestVersionFolder, 'bin', 'Hostx64', 'x64', 'mspdbcmf.exe')

    if (![System.IO.File]::Exists($mspdbcmfPath)) {
        throw [System.IO.FileNotFoundException]::New("mspdbcmf.exe not found at $mspdbcmfPath")
    }

    return $mspdbcmfPath
}

[string]$mspdbcmfPath = Find-mspdbcmf
echo 'mspdbcmf = ' $mspdbcmfPath

# needed for build task to get timestamps
set MSBUILDENABLEALLPROPERTYFUNCTIONS=1
dotnet clean --configuration Release
dotnet publish -c Release -f net10.0-windows10.0.19041.0 /p:GenerateAppxPackageOnBuild=true /p:MsPdbCmfExeFullpath=$mspdbcmfPath
copy bin\Release\net10.0-windows10.0.19041.0\win-x64\*_x64.msix ..\..\..\Support\CurrentBuild\Windows
set MSBUILDENABLEALLPROPERTYFUNCTIONS=0
pause