#Requires -Modules @{ ModuleName = 'Pester'; ModuleVersion = '6.2.0' }

function New-PesterTest {
    [CmdletBinding()]
    param ()
    Invoke-Pester
}