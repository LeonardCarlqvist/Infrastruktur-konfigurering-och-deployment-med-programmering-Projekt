
#Läser tjänstens namn från filen som Terraform skapade
$config = Get-Content "$PSScriptRoot\..\output\config.json" | ConvertFrom-Json
$name = $config.service_name

#Sökvägen till loggfilen, och skapar logg-mappen om den saknas
$logFile = "$PSScriptRoot\..\logs\log.txt"
New-Item -ItemType Directory -Force -Path (Split-Path $logFile) | Out-Null

# Funktion som skriver en rad med tid i logeen och på skärmen
function Write-Log($message) {
    $line = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') - $message"
    Add-Content -Path $logFile -Value $line
    Write-Host $line
}

try {
    #Hämtar tjänsten med det angivna namnet och kontrollerar dess status, ger fel om tjänsten inte finns
    $service = Get-Service -Name $name -ErrorAction Stop
    
    if ($service.Status -ne "Running") {
        Write-Log "Tjänsten $name är inte igång. Försöker starta tjänsten..."
        Start-Service -Name $name
        Write-Log "Tjänsten $name har startats."
    }
    else {
        Write-Log "Tjänsten $name är redan igång."
    }
}
catch {
    # om något går fel skrivs felet i loggen
    Write-Log "FEL: $_"
}
