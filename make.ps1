[CmdletBinding(SupportsShouldProcess)]
param (
    [Parameter(Mandatory, ValueFromPipeline, Position = 0)]
    [ArgumentCompleter( {
            param ( $commandName,
                $parameterName,
                $wordToComplete,
                $commandAst,
                $fakeBoundParameters )

            # $fakeBoundParameters is empty after a trailing comma, so read already chosen targets from the AST
            $chosen = $commandAst.FindAll({
                    $args[0] -is [Management.Automation.Language.StringConstantExpressionAst] -and
                    $args[0] -ne $commandAst.CommandElements[0]
                }, $true) |
                ForEach-Object Value

            # Parse the psm1 directly: Get-Module -ListAvailable caches its analysis for the lifetime of the process
            [Management.Automation.Language.Parser]::ParseFile("$PSScriptRoot\.make\.make.psm1", [ref]$null, [ref]$null).
                FindAll({ $args[0] -is [Management.Automation.Language.FunctionDefinitionAst] }, $false).Name |
                Where-Object { $_ -clike 'New-*' } |
                ForEach-Object { $_ -creplace '^New-' } |
                Where-Object { $_ -like "*$wordToComplete*" -and ($_ -notin $chosen -or $_ -eq $wordToComplete) } |
                Sort-Object { $_ -notlike "$wordToComplete*" }, { $_ }
        } )]
    [string[]]$Targets
)

dynamicparam {}

begin {
    Import-Module .\.make -Force
    [Collections.ArrayList]$targetList = @()
}

process {
    if ($MyInvocation.ExpectingInput) {
        [void]$targetList.Add($_)
    }
    else {
        [void]$targetList.AddRange($Targets)
    }
}

end {
    foreach ($target in $targetList) {
        & ".make\New-$target"
    }
}

clean {}

