function New-AdrEnvironment {
    [CmdLetBinding(SupportsShouldProcess)]
    param(
        [Parameter(ValueFromPipeline)]
        [string]$Path = 'ADR'
    )
    begin{}
    process{
        $Path = $PSCmdlet.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Path)
        if (-not (Test-Path -Path $Path -PathType Container)) {
            New-Item -ItemType Directory -Path $Path -Force | Out-Null
        }
        $fileEnumerator = [System.IO.Directory]::EnumerateFileSystemEntries($Path)
        if ($fileEnumerator.GetEnumerator().MoveNext()) {
            throw "$Path is not empty."
        }
        New-Item -ItemType File -Path (Join-Path $Path '.adr.json') -Force | Out-Null
        Get-Item -Path $Path
    }
    end{}
}
function Test-AdrEnvironment {
    [CmdLetBinding()]
    param(
        [Parameter(ValueFromPipeline)]
        [string]$Path = (Join-Path (Get-Location) 'ADR')
    )
    begin{}
    process{
        # throw not implemented exception
        throw "Test-AdrEnvironment is not implemented."
    }
    end{}
}
function New-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Add-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Set-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Remove-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Get-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Search-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Submit-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Approve-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Deny-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Set-AdrStatus {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Set-AdrNumber {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Unpublish-Adr {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Get-AdrContentHash {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}
function Test-AdrContentIntegrity {
    [CmdLetBinding()]
    param()
    begin{}
    process{}
    end{}
}

# `Search-Adr` and `Unpublish-Adr` are listed but their behavior is unspecified.