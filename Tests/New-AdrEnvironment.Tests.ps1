BeforeAll {
    Get-Module -Name PsAdr | Remove-Module -Force -ErrorAction Ignore
    Import-Module (Split-Path $PSScriptRoot) -PassThru -Force
}

Describe "New-AdrEnvironment" {
    BeforeEach {
        if (Test-Path -Path ".tests") {
            Remove-Item -Path ".tests" -Recurse -Force -ErrorAction Ignore
        }
        New-Item -Path ".tests" -ItemType Directory -Force | Out-Null
        Push-Location -Path ".tests"
    }
    Context "Success scenarios" {
        It "Creates a new default ADR environment (missing folder)" {
            $result = New-AdrEnvironment
            $result | Should-HaveType [IO.DirectoryInfo]
            Test-Path (Join-Path $result ".adr.json") -PathType Leaf | Should-BeTrue
        }
        It "Create a new default ADR environment (existing folder)" {
            New-Item -Path "ADR" -ItemType Directory -Force | Out-Null
            $result = New-AdrEnvironment
            $result | Should-HaveType [IO.DirectoryInfo]
            Test-Path (Join-Path $result ".adr.json") -PathType Leaf | Should-BeTrue
        }
        It "Creates a new custom ADR environment (missing folder)" {
            $result = New-AdrEnvironment -Path "Custom"
            $result | Should-HaveType [IO.DirectoryInfo]
            Test-Path (Join-Path $result ".adr.json") -PathType Leaf | Should-BeTrue
        }
        It "Create a new custom ADR environment (existing folder)" {
            New-Item -Path "Custom" -ItemType Directory -Force | Out-Null
            $result = New-AdrEnvironment -Path "Custom"
            $result | Should-HaveType [IO.DirectoryInfo]
            Test-Path (Join-Path $result ".adr.json") -PathType Leaf | Should-BeTrue
        }
    }
    Context "Error scenarios" {
        It "Throws an exception when default folder already exists and is not empty" {
            New-Item -Path "ADR" -ItemType Directory -Force | Out-Null
            New-Item -Path "ADR\file.txt" -ItemType File -Force | Out-Null
            { New-AdrEnvironment } | Should-Throw
        }
        It "Throws an exception when custom folder already exists and is not empty" {
            New-Item -Path "Custom" -ItemType Directory -Force | Out-Null
            New-Item -Path "Custom\file.txt" -ItemType File -Force | Out-Null
            { New-AdrEnvironment -Path "Custom" } | Should-Throw
        }
    }
    AfterEach {
        Pop-Location
        if (Test-Path -Path ".tests") {
            Remove-Item -Path ".tests" -Recurse -Force -ErrorAction Ignore
        }
    }
}
