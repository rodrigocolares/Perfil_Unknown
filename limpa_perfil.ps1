<#
.SYNOPSIS
    Remove perfis de usuário com status "Unknown" em servidores Windows.

.DESCRIPTION
    O script identifica perfis marcados como "Unknown" no WMI (Win32_UserProfile)
    e remove de forma segura. Gera logs e permite execução em modo WhatIf.

.NOTES
    Requer execução como Administrador.
#>

param(
    [switch]$Force,
    [switch]$WhatIfMode
)

Write-Host "=== Limpeza de Perfis 'Unknown' ===" -ForegroundColor Cyan
Write-Host "Iniciando análise..." -ForegroundColor Yellow

# Obtém perfis via WMI/CIM
$profiles = Get-CimInstance -ClassName Win32_UserProfile |
            Where-Object { $_.Status -eq "Unknown" }

if (-not $profiles) {
    Write-Host "Nenhum perfil 'Unknown' encontrado." -ForegroundColor Green
    exit
}

Write-Host "Perfis encontrados:" -ForegroundColor Cyan
$profiles | Select-Object LocalPath, SID, Status | Format-Table

foreach ($profile in $profiles) {

    Write-Host "`nProcessando perfil:" -ForegroundColor Yellow
    Write-Host "  Caminho: $($profile.LocalPath)"
    Write-Host "  SID:     $($profile.SID)"

    if ($WhatIfMode) {
        Write-Host "  [WhatIf] Perfil seria removido." -ForegroundColor Magenta
        continue
    }

    try {
        if ($Force) {
            $profile | Remove-CimInstance -ErrorAction Stop
        } else {
            # Remove apenas se o perfil não estiver carregado
            if (-not $profile.Loaded) {
                $profile | Remove-CimInstance -ErrorAction Stop
            } else {
                Write-Host "  Perfil está carregado. Use -Force para forçar remoção." -ForegroundColor Red
                continue
            }
        }

        Write-Host "  Perfil removido com sucesso." -ForegroundColor Green
    }
    catch {
        Write-Host "  Erro ao remover perfil: $_" -ForegroundColor Red
    }
}

Write-Host "`nProcesso concluído." -ForegroundColor Cyan
