
param($REDE)

# SCRITP TESTE DE PING_SWEEP EM POWERSHELL 
# DESENVOLVIDO POR N00B_X64 PARA TESTE DE AULA PRATICA DESEC


if( !$REDE){

    echo ""
    Write-Host "*******//// Modo de Uso \\\\************" -ForegroundColor Red
    Write-Host "****///// scritp.ps1 <REDE> \\\\********" -ForegroundColor Red
    Write-Host "**//// D3s3nv0lv1d0 p0r : N00b_x64 \\\**" -ForegroundColor Red
    Write-Host 
    echo ""
    exit 0 
}

Write-Host ""
Write-Host "****** AGUARDE 1s PARA INICAR NOSSO PING 5WEEP ********" -ForegroundColor Yellow
Write-Host ""

sleep 1 # // espera 1 segundo para iniciar

Write-Host "*******************************************************" -ForegroundColor Red
Write-Host "***** INICIANDO PING SWEEP NA REDE $REDE.1/24 ***" -ForegroundColor Red
Write-Host "*******************************************************" -ForegroundColor Red
Write-Host "*******************************************************" -ForegroundColor Red


$data = Get-Date -Format "yyyy-MM-dd_HH-mm"


#New-Item -Path ".\host_ativos_$data.txt" -ItemType "File"

try {
    foreach ($H in $(1..10)) {
        $ping_swp =  ping -n 1 -w 1 "$REDE.$H" | Select-String "bytes=32"

       if ($ping_swp -match "bytes=32"){
        Write-Host "[+] - IP [$REDE.$H] =>  ATIVO " -ForegroundColor Green
 
        $ping_swp.Line.Split(" ")[2] -replace ":","" | ConvertTo-Json -Depth 100  | Out-File -FilePath ".\host_ativos_$data.json" -Append
       }

    }


} catch {
 
 Write-Host "Erro ao executar o Script ..."

}
