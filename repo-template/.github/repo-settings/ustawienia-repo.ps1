# Bezpieczne ustawienia repozytorium GitHub (uruchamiasz sama; wymaga: gh auth login)
# Uzycie: powershell -ExecutionPolicy Bypass -File .\.github\repo-settings\ustawienia-repo.ps1 -Repo wlasciciel/nazwa
param([Parameter(Mandatory = $true)][string]$Repo)
$ErrorActionPreference = 'Continue'

function Api($method, $path, $json) {
    if ($json) {
        $tmp = New-TemporaryFile
        [IO.File]::WriteAllText($tmp, $json, (New-Object System.Text.UTF8Encoding($false)))
        gh api -X $method $path --input $tmp.FullName | Out-Null
        Remove-Item $tmp
    } else {
        gh api -X $method $path | Out-Null
    }
    if ($LASTEXITCODE -eq 0) { Write-Host "OK   $method $path" -ForegroundColor Green }
    else { Write-Host "POMINIETO $method $path (czesto: repo prywatne bez GitHub Pro; patrz README)" -ForegroundColor Yellow }
}

Write-Host "== Ustawienia dla $Repo" -ForegroundColor Cyan
# Scalanie: tylko squash, tytul PR jako tytul commita (Conventional Commits dla release-please), usuwanie galezi po scaleniu
Api PATCH "repos/$Repo" '{"allow_squash_merge":true,"allow_merge_commit":false,"allow_rebase_merge":false,"squash_merge_commit_title":"PR_TITLE","squash_merge_commit_message":"PR_BODY","delete_branch_on_merge":true}'
# Actions: domyslnie tylko odczyt, release-please moze tworzyc PR
Api PUT "repos/$Repo/actions/permissions/workflow" '{"default_workflow_permissions":"read","can_approve_pull_request_reviews":true}'
# Dependabot: alerty i automatyczne poprawki bezpieczenstwa
Api PUT "repos/$Repo/vulnerability-alerts" $null
Api PUT "repos/$Repo/automated-security-fixes" $null
# Secret scanning + push protection
Api PATCH "repos/$Repo" '{"security_and_analysis":{"secret_scanning":{"status":"enabled"},"secret_scanning_push_protection":{"status":"enabled"}}}'
# CodeQL (konfiguracja domyslna)
Api PATCH "repos/$Repo/code-scanning/default-setup" '{"state":"configured"}'
# Ochrona main: wymagany zielony CI, zakaz force push i usuwania
Api PUT "repos/$Repo/branches/main/protection" '{"required_status_checks":{"strict":true,"contexts":["secrets","python","node"]},"enforce_admins":false,"required_pull_request_reviews":null,"restrictions":null,"allow_force_pushes":false,"allow_deletions":false}'
Write-Host "`nGotowe. Sprawdz w GitHub: Settings -> Branches oraz Security." -ForegroundColor Green
