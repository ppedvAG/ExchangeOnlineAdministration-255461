Connect-ExchangeOnline

#Keiner kann mehr buchen...nur wer in der Policy erfasst wurde
Set-CalendarProcessing -Identity "RaumMailbox" -AllBookInPolicy $false

#Benutzer in Policy einbinden
Set-CalendarProcessing -Identity "RaumMailbox" -BookInPolicy user1@domain.com,user2@domain.com

#für Gruppen
Set-CalendarProcessing -Identity "RaumMailbox" -BookInPolicy gruppe@domain.com

#Überprüfen der Einstellungen
Get-CalendarProcessing -Identity "RaumMailbox" | Select-Object BookInPolicy

#Genehmigung für nicht berechtigte Benutzer
Set-CalendarProcessing -Identity "RaumMailbox" -AllRequestInPolicy $true

#alle nicht berechtigten Benutzer autm. ablehnen
Set-CalendarProcessing -Identity "RaumMailbox" -AllRequestOutOfPolicy $false


