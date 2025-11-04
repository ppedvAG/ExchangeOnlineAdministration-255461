Connect-ExchangeOnline


Set-MailboxAutoReplyConfiguration alland –AutoReplyState Scheduled –StartTime “1/16/2024” –EndTime “1/18/2024”` -ExternalMessage "Huhu" -InternalMessage "huhu"
–EndTime “1/18/2024”`–ExternalMessage “Blabla” –InternalMessage “Blabla”

Get-Mailbox -Identity admin@M365xxxxxx.onmicrosoft.com | fl

Get-EXOMailboxStatistics -Identity admin@M365xxxxxx.onmicrosoft.com|fl

Get-EXOMailbox | Get-EXOMailboxStatistics|sort totalitemsize -desc |ft Displayname,itemcount,totalitemsize 

Get-Mailbox | Set-Mailbox -MaxSendSize 10MB

Add-MailboxPermission -Identity AlexW -User Hugo -AccessRights fullacces -AutoMapping:$false

Add-MailboxFolderPermission -Identity konferenzraum1:\calendar -User XXX -AccessRights publishingeditor

get-help Add-MailboxFolderPermission -Detailed

Add-MailboxFolderPermission -Identity alland:\inbox -User admin -AccessRights owner

Get-MailboxFolderPermission -Identity admin:\inbox

Get-MailboxPermission -Identity admin

Add-MailboxPermission -Identity admin -User alland -AccessRights reviewer

get-help Add-MailboxPermission -Detailed

Get-Mailbox