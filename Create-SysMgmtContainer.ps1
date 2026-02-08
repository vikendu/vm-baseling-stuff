$DomainDN = ([adsi]"").distinguishedName
$ContainerPath = "CN=System,$DomainDN"
$SystemManagement = [adsi]"LDAP://CN=System Management,$ContainerPath"

if (!($SystemManagement.Path)) {
    $SysContainer = [adsi]"LDAP://$ContainerPath"
    $NewContainer = $SysContainer.Create("container", "CN=System Management")
    $NewContainer.SetInfo()
    Write-Host "Container 'System Management' created successfully." -ForegroundColor Green
} else {
    Write-Host "Container already exists." -ForegroundColor Yellow
}

$TargetDN = "CN=System Management,CN=System,$DomainDN"
$SCCMServerName = "$($env:COMPUTERNAME)$" # Targets current computer account
$SCCMSid = (Get-ADComputer -Identity $SCCMServerName).SID

$TargetObj = [ADSI]"LDAP://$TargetDN"
$Sec = $TargetObj.psbase.ObjectSecurity

$Identity = New-Object System.Security.Principal.SecurityIdentifier($SCCMSid)
$AdRights = [System.DirectoryServices.ActiveDirectoryRights]::GenericAll
$AccessType = [System.Security.AccessControl.AccessControlType]::Allow
$Inheritance = [System.DirectoryServices.ActiveDirectorySecurityInheritance]::All

$NewRule = New-Object System.DirectoryServices.ActiveDirectoryAccessRule($Identity, $AdRights, $AccessType, $Inheritance)

$Sec.AddAccessRule($NewRule)
$TargetObj.psbase.CommitChanges()

Write-Host "Success: Permissions applied to $TargetDN" -foregroundcolor Green