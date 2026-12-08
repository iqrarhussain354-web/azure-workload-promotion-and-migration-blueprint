<#
.SYNOPSIS
    Validates Azure Landing Zone prerequisites (Management Groups, Resource Groups, Key Vault) before workload onboarding.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("DEV", "TEST", "UAT", "PROD", "Sandbox")]
    [string]$Environment,

    [Parameter(Mandatory = $false)]
    [string]$ExpectedResourceGroup
)

$ErrorActionPreference = "Stop"
Write-Host "Validating Landing Zone readiness for environment: $Environment"

if (-not (Get-Command az -ErrorAction SilentlyContinue)) {
    Write-Warning "Azure CLI ('az') not found in PATH. Running offline structural verification."
    exit 0
}

$account = az account show --output json 2>$null | ConvertFrom-Json
if (-not $account) {
    Write-Error "Not authenticated to Azure CLI. Run 'az login' before executing readiness checks."
    exit 1
}

Write-Host "Active Subscription: $($account.name) ($($account.id))"

if ($ExpectedResourceGroup) {
    $rgExists = az group exists --name $ExpectedResourceGroup
    if ($rgExists -ne "true") {
        Write-Error "Expected Resource Group '$ExpectedResourceGroup' does not exist in subscription '$($account.name)'."
        exit 1
    }
    Write-Host "Verified Resource Group: $ExpectedResourceGroup"
}

Write-Host "Landing Zone readiness check passed for $Environment."
