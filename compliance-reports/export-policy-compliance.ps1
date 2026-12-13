<#
.SYNOPSIS
    Exports Azure Policy compliance state summary for a Management Group.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ManagementGroupId,

    [string]$OutputFile = ".\policy-compliance-report.json"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "[Compliance] Querying Azure Policy state for MG: $ManagementGroupId" -ForegroundColor Cyan

$states = az policy state summarize --management-group $ManagementGroupId -o json | ConvertFrom-Json
$summary = $states.policyAssignments | ForEach-Object {
    [PSCustomObject]@{
        AssignmentId       = $_.policyAssignmentId
        CompliantResources = $_.results.resourceDetails[0].count
        NonCompliantCount  = $_.results.nonCompliantResources
    }
}

$summary | ConvertTo-Json -Depth 4 | Set-Content -Path $OutputFile -Encoding UTF8
Write-Host "[Compliance] Report saved to $OutputFile" -ForegroundColor Green
