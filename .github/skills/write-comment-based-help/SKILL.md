---
name: write-comment-based-help
description: "Create or update PowerShell comment-based help for functions and script files."
disable-model-invocation: true
argument-hint: "Function names or PowerShell file paths to document"
---
Create or update comment-based help for the PowerShell functions or script files identified in the request or attached context.
If no target is identifiable, ask which functions or files to document before editing.

Follow Microsoft's [about_Comment_Based_Help documentation](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_comment_based_help).

## Inspect before writing

- Read each target's implementation, parameter declarations, and existing help. Consult relevant tests, callers, and workspace documentation as needed to establish behavior.
- For a function target, document that function only. For a script file (`.ps1`), document its script-level interface and its declared functions unless the request narrows the scope. For a module file (`.psm1`), document its declared functions; do not invent a script-level interface for the module.
- Describe implemented behavior, not planned functionality. Do not invent defaults, return types, errors, dependencies, or supported parameter combinations. If behavior cannot be established, ask rather than guess.
- Preserve accurate existing help and follow the file's language, indentation, and formatting conventions.

## Write the help

Use a contiguous `<# ... #>` comment block. Every function and script help block MUST contain `.SYNOPSIS`, `.DESCRIPTION`, at least one `.EXAMPLE`, `.INPUTS`, and `.OUTPUTS`, with meaningful content.
If the target declares parameters, a `.PARAMETER <Parameter-Name>` section MUST be present for each explicitly declared parameter. Omit `.PARAMETER` only when there are no explicitly declared parameters.

Required sections:

- `.SYNOPSIS`: A concise sentence describing the function or script.
- `.DESCRIPTION`: Explain its purpose, important behavior, prerequisites, and observable side effects.
- `.PARAMETER <Name>`: Document every explicitly declared parameter, using its exact name without `$`. Explain its meaning and, where applicable, units, accepted values, defaults, parameter-set restrictions, and pipeline binding. Do not duplicate automatically supplied common parameters.
- `.EXAMPLE`: Include at least one realistic invocation followed by a brief explanation. Add examples for materially different parameter sets or workflows when useful. Use valid parameter combinations, explain prerequisites, and do not fabricate sample output. Clearly identify examples that modify or delete data.
- `.INPUTS`: Identify the actual .NET types accepted through the pipeline and how they bind. Use `None` when pipeline input is not supported; do not confuse ordinary arguments with pipeline input.
- `.OUTPUTS`: Identify the actual types emitted to the success output stream, including custom types where applicable. Use `None` when nothing is returned. Do not treat verbose messages, warnings, errors, or file side effects as return values, and do not rely solely on an `[OutputType()]` declaration.
Optional sections:

- `.NOTES`: Optional but recommended for complex functions when context warrants it. Include only useful, verified operational caveats or dependencies. Omit it when unnecessary; do not invent author names or dates.
- `.LINK`: Include verified related commands or documentation when useful. Omit it otherwise.

Put section content on the lines following its keyword. Repeat `.PARAMETER`, `.EXAMPLE`, `.INPUTS`, `.OUTPUTS`, or `.LINK` as needed, but use only one `.SYNOPSIS` and one `.DESCRIPTION` per help block.
Do not add unsupported keywords such as `.SYNTAX` or `.RETURNS`; PowerShell generates command syntax from the declaration.
Preserve existing external-help or help-forwarding directives. If they conflict with the requested comment-based help, ask before changing the help source.

## Place the help correctly

- Comment-based help for a function MUST appear at the beginning of the function body, before attributes, `param`, and executable logic. This workspace rule applies to both new and existing help. Move existing function help from any other location to the beginning of the body; do not leave a duplicate block behind.
- Preserve existing valid script-help placement.
- For new script help, place it at the beginning of the file, after any required leading comments or directives and before executable statements. If the first statement is a function declaration, leave at least two blank lines between the script help and that declaration so PowerShell does not associate the help with the function.
- Separate help from preceding unrelated comments with at least one blank line.
- Script help may also appear at the end of an unsigned script. For a signed script, help belongs at the beginning; warn that editing invalidates its signature and obtain approval before editing. Do not remove or regenerate signatures.

Required function-help placement:

```powershell
function Get-Function {
    <#
        .SYNOPSIS
            Describes the function's purpose.
        .DESCRIPTION
            Explains the function's implemented behavior.
        .EXAMPLE
            Get-Function

            Invokes the function without arguments.
        .INPUTS
            None.
        .OUTPUTS
            None.
    #>

    [CmdletBinding()]
    param ()

    # Function logic follows.
}
```

## Verify and report

- Change help comments only. Do not alter executable code, parameter attributes, exports, or behavior to match the documentation.
- Parse edited PowerShell files using `System.Management.Automation.Language.Parser` and check for syntax errors.
- Verify that every documented function's help block is at the beginning of its body, before attributes, `param`, and executable logic.
- Verify that each help block contains all mandatory sections with meaningful content, at least one `.EXAMPLE`, and a `.PARAMETER` section for every explicitly declared parameter.
- When safe, inspect the resolved help with `Get-Help <FunctionName> -Full` or `Get-Help .\Script.ps1 -Full`. Verify that each block belongs to its intended target and that parameter descriptions and examples appear correctly.
- Do not execute scripts or examples, or import modules with unverified side effects, merely to validate help. If runtime help validation is unsafe or unavailable, report that limitation rather than claiming it passed.
- Summarize the documented targets and validation performed, including any unresolved questions.
