# Infrastruktur-konfigurering-och-deployment-med-programmering-Projekt

## Målet 
 Automatisera kontroll av en tjänst i detta fall Spooler då det är lätt att visa och inte skadar min privata dator.

## Tekniker 
 Jag använde mig av Powershell och Terraform då en kompis rekommenderade att köra med det eftersom jag tycker detta är extremt svårt.

## Genomförande

### 1. Förbredelser
Jag installerade Terraform och Git med winget, skapade ett repo på GitHub och kopplade min dator till kontot med SSH-nyckel. Efter det så klonade jag repot och skapade projekstrukturen.

### 2. Terraform
Jag skrev filen main.tf. Den innehåller en provider (local), en variable (service_name = "Spooler") och en resurs (local_file) som skapar filen output/config.json. Jag körde terraform init och terraform apply.
Det resulterar i en config.json med namnet på tjänsten som ska kontrolleras.

## 3. Powershell-skriptet
Jag skrev verify-services.ps1. Skriptet gör följande:
1. Läser config.json och hämtar tjänstens namn.
2. Kontrollerar om tjänsten körs.
3. Startar tjänsten om den är stoppad.
4. Skriver allt till log/logs.txt med tidsstämpel. Felhantering görs med try/catch.


## 4. Test och felsökning
- Jag testade skriptet genom att stoppa Spooler och köra skriptet.
- Jag stötte på några slarvfel som gjorde att jag fick en del felmeddelanden.
- Mellanslag i sölväg ledde till att filen inte kunde hittas.
- Jag lyckades skriva stor bokstav på egenskapsnamnet så det matchade inte config.json.
- Å Ä och Ö kunde inte visas som de skulle så jag sparade filen som UTF -8 med BOM.
- Start-Service misslyckades då terminalen krävde administratörs rättigheter, jag startade om VS code som admin detta löste problemet.


## Git
Jag har utfört commits lite tight då jag jobbat splittrat med projektet och haft extremt mycket att göra så var redan vissa saker färdiga innan jag gjorde commits.

## Resultat

### Resultat 
Nu när jag kör skriptet så fungerar det som det ska jag får de meddelanden som ska visas beroände på om tjänsten är igång eller inte. 

### Egen reflektion
Den stora känslan jag fick var förvåning över att det inte krävdes mycket kod alls för att skapa ett skript som gör något riktigt.

### Git-Repo

>https://github.com/LeonardCarlqvist/Infrastruktur-konfigurering-och-deployment-med-programmering-Projekt