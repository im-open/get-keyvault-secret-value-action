param (
  [Parameter( Mandatory=$true)]
  [string]$secretName,

  [Parameter( Mandatory=$true)]
  [string]$vaultName,

  [string]$envVarName,
  [string]$subscription
)

Write-Output "::debug::Retrieving secret value [${secretName}] from [${vaultName}]"

$arguments = 
  "--name", $secretName, 
  "--vault-name", $vaultName

if ($subscription) {
  $arguments += "--subscription" 
  $arguments += $subscription
}

# https://docs.microsoft.com/en-us/cli/azure/keyvault/secret?view=azure-cli-latest#az-keyvault-secret-show
$secret = & az "keyvault" "secret" "show" $arguments | ConvertFrom-Json

if (!$secret.attributes.enabled) {
  Write-Output "::error title=Secret [${secretName}] is not enabled"
  Exit 1
}

# Very important to mask the secret value so it doesn't show up in logging
Write-Output "::add-mask::$($secret.value)"

# Generate outputs
Write-Output "::set-output name=result::$($secret.value)"

if ($envVarName) {
  # https://www.jamescroft.co.uk/setting-github-actions-environment-variables-in-powershell/
  echo "${envVarName}=$($secret.value)" | Out-File -FilePath $Env:GITHUB_ENV -Encoding utf-8 -Append
  Write-Output "::debug::Environment variable [${envVarName}] output with secret value"
}
