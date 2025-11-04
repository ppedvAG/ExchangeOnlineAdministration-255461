#Connect-ExchangeOnline 

$StartDate = "2024-08-01T00:00:00Z" 
$EndDate = "2024-12-31T23:59:59Z"   
$AuditLogs = Search-UnifiedAuditLog -StartDate $StartDate -EndDate $EndDate -RecordType Exchangeitem -Operations "Send" -ResultSize 5000
$Result = $AuditLogs |
    Group-Object -Property UserIds |
    Select-Object @{Name="Benutzer"; Expression={($_.Name -join ",")}}, @{Name="Gesendete Mails"; Expression={$_.Count}}
$Result | Sort-Object -Property "Gesendete Mails" -Descending | ft -AutoSize 

$HtmlReport = "C:\Reports\GesendeteEmailsReport.html"
$Result |
    Sort-Object -Property "Gesendete Mails" -Descending |
    ConvertTo-Html -Property Benutzer, "Gesendete Mails" -Head "<style>table {border-collapse: collapse; width: 100%;} th, td {border: 1px solid black; padding: 8px; text-align: left;} th {background-color: #f2f2f2;}</style>" -Title "E-Mail-Versandbericht-Okt-Dez2024" |
    Out-File -FilePath $HtmlReport

Start-Process -FilePath $HtmlReport