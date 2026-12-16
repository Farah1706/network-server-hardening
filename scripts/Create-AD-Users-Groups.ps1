Import-Module ActiveDirectory

$DomainDN = "DC=datacenter,DC=local"
$DefaultPassword = Read-Host "Initial password for the new accounts" -AsSecureString
$CompanyName = "DataCenter Security Group"

# =========================
# 1. Create OUs
# =========================
$OUs = @(
    "IT",
    "HR",
    "Sales",
    "Finance",
    "DataCenter Admins"
)

foreach ($OU in $OUs) {
    $ExistingOU = Get-ADOrganizationalUnit -Filter "Name -eq '$OU'" -ErrorAction SilentlyContinue

    if (-not $ExistingOU) {
        New-ADOrganizationalUnit -Name $OU -Path $DomainDN
        Write-Host "Created OU: $OU" -ForegroundColor Green
    }
    else {
        Write-Host "OU already exists: $OU" -ForegroundColor Yellow
    }
}

# =========================
# 2. Create Professional Security Groups
# =========================
$Groups = @(
    @{
        Name="SG - IT Administrators"
        Sam="SG_IT_Admins"
        OU="IT"
        Description="Security group for IT administrators who manage systems and technical support."
    },
    @{
        Name="SG - HR Department Users"
        Sam="SG_HR_Users"
        OU="HR"
        Description="Security group for Human Resources employees."
    },
    @{
        Name="SG - Sales Department Team"
        Sam="SG_Sales_Team"
        OU="Sales"
        Description="Security group for Sales department employees."
    },
    @{
        Name="SG - Finance Department Staff"
        Sam="SG_Finance_Staff"
        OU="Finance"
        Description="Security group for Finance department employees."
    },
    @{
        Name="SG - Data Center Administrators"
        Sam="SG_DC_Admins"
        OU="DataCenter Admins"
        Description="Security group for administrators responsible for data center systems."
    }
)

foreach ($Group in $Groups) {
    $OUPath = "OU=$($Group.OU),$DomainDN"

    $ExistingGroup = Get-ADGroup -Filter "SamAccountName -eq '$($Group.Sam)'" -ErrorAction SilentlyContinue

    if (-not $ExistingGroup) {
        New-ADGroup `
            -Name $Group.Name `
            -SamAccountName $Group.Sam `
            -GroupCategory Security `
            -GroupScope Global `
            -Path $OUPath `
            -Description $Group.Description

        Write-Host "Created security group: $($Group.Name)" -ForegroundColor Green
    }
    else {
        Write-Host "Security group already exists: $($Group.Name)" -ForegroundColor Yellow
    }
}

# =========================
# 3. Create Realistic Users and Add Them to Groups
# =========================
$Users = @(
    # IT Department
    @{
        First="Ahmed"; Last="Al Mansoori"; Sam="ahmed.almansoori"; OU="IT"; Group="SG_IT_Admins"
        Title="IT Systems Administrator"; Department="Information Technology"
    },
    @{
        First="Emily"; Last="Carter"; Sam="emily.carter"; OU="IT"; Group="SG_IT_Admins"
        Title="Network Support Engineer"; Department="Information Technology"
    },
    @{
        First="Yuki"; Last="Tanaka"; Sam="yuki.tanaka"; OU="IT"; Group="SG_IT_Admins"
        Title="Server Support Specialist"; Department="Information Technology"
    },
    @{
        First="Raj"; Last="Patel"; Sam="raj.patel"; OU="IT"; Group="SG_IT_Admins"
        Title="IT Security Analyst"; Department="Information Technology"
    },
    @{
        First="Minji"; Last="Kim"; Sam="minji.kim"; OU="IT"; Group="SG_IT_Admins"
        Title="Systems Support Technician"; Department="Information Technology"
    },

    # HR Department
    @{
        First="Fatima"; Last="Al Nuaimi"; Sam="fatima.alnuaimi"; OU="HR"; Group="SG_HR_Users"
        Title="HR Manager"; Department="Human Resources"
    },
    @{
        First="Olivia"; Last="Bennett"; Sam="olivia.bennett"; OU="HR"; Group="SG_HR_Users"
        Title="Recruitment Officer"; Department="Human Resources"
    },
    @{
        First="Aisha"; Last="Khan"; Sam="aisha.khan"; OU="HR"; Group="SG_HR_Users"
        Title="Employee Relations Coordinator"; Department="Human Resources"
    },
    @{
        First="Hiroshi"; Last="Sato"; Sam="hiroshi.sato"; OU="HR"; Group="SG_HR_Users"
        Title="Training Coordinator"; Department="Human Resources"
    },
    @{
        First="James"; Last="Wilson"; Sam="james.wilson"; OU="HR"; Group="SG_HR_Users"
        Title="HR Assistant"; Department="Human Resources"
    },

    # Sales Department
    @{
        First="Omar"; Last="Haddad"; Sam="omar.haddad"; OU="Sales"; Group="SG_Sales_Team"
        Title="Sales Manager"; Department="Sales"
    },
    @{
        First="Sophie"; Last="Turner"; Sam="sophie.turner"; OU="Sales"; Group="SG_Sales_Team"
        Title="Account Executive"; Department="Sales"
    },
    @{
        First="Daniel"; Last="Brooks"; Sam="daniel.brooks"; OU="Sales"; Group="SG_Sales_Team"
        Title="Sales Representative"; Department="Sales"
    },
    @{
        First="Priya"; Last="Nair"; Sam="priya.nair"; OU="Sales"; Group="SG_Sales_Team"
        Title="Client Relationship Officer"; Department="Sales"
    },
    @{
        First="Jiho"; Last="Park"; Sam="jiho.park"; OU="Sales"; Group="SG_Sales_Team"
        Title="Business Development Associate"; Department="Sales"
    },

    # Finance Department
    @{
        First="Layla"; Last="Al Farsi"; Sam="layla.alfarsi"; OU="Finance"; Group="SG_Finance_Staff"
        Title="Finance Manager"; Department="Finance"
    },
    @{
        First="William"; Last="Harris"; Sam="william.harris"; OU="Finance"; Group="SG_Finance_Staff"
        Title="Senior Accountant"; Department="Finance"
    },
    @{
        First="Meera"; Last="Iyer"; Sam="meera.iyer"; OU="Finance"; Group="SG_Finance_Staff"
        Title="Financial Analyst"; Department="Finance"
    },
    @{
        First="Hana"; Last="Kobayashi"; Sam="hana.kobayashi"; OU="Finance"; Group="SG_Finance_Staff"
        Title="Payroll Officer"; Department="Finance"
    },
    @{
        First="Noah"; Last="Anderson"; Sam="noah.anderson"; OU="Finance"; Group="SG_Finance_Staff"
        Title="Accounts Assistant"; Department="Finance"
    },

    # Data Center Admins
    @{
        First="Khalid"; Last="Al Marri"; Sam="khalid.almarri"; OU="DataCenter Admins"; Group="SG_DC_Admins"
        Title="Data Center Administrator"; Department="Data Center Operations"
    },
    @{
        First="Ethan"; Last="Miller"; Sam="ethan.miller"; OU="DataCenter Admins"; Group="SG_DC_Admins"
        Title="Infrastructure Administrator"; Department="Data Center Operations"
    },
    @{
        First="Sana"; Last="Rahman"; Sam="sana.rahman"; OU="DataCenter Admins"; Group="SG_DC_Admins"
        Title="Data Center Security Administrator"; Department="Data Center Operations"
    },
    @{
        First="Kenji"; Last="Yamamoto"; Sam="kenji.yamamoto"; OU="DataCenter Admins"; Group="SG_DC_Admins"
        Title="Server Infrastructure Engineer"; Department="Data Center Operations"
    },
    @{
        First="Grace"; Last="Morgan"; Sam="grace.morgan"; OU="DataCenter Admins"; Group="SG_DC_Admins"
        Title="Backup and Recovery Administrator"; Department="Data Center Operations"
    }
)

foreach ($User in $Users) {
    $OUPath = "OU=$($User.OU),$DomainDN"
    $FullName = "$($User.First) $($User.Last)"
    $UPN = "$($User.Sam)@datacenter.local"

    $ExistingUser = Get-ADUser -Filter "SamAccountName -eq '$($User.Sam)'" -ErrorAction SilentlyContinue

    if (-not $ExistingUser) {
        New-ADUser `
            -Name $FullName `
            -GivenName $User.First `
            -Surname $User.Last `
            -DisplayName $FullName `
            -SamAccountName $User.Sam `
            -UserPrincipalName $UPN `
            -AccountPassword $DefaultPassword `
            -Enabled $true `
            -Path $OUPath `
            -Title $User.Title `
            -Department $User.Department `
            -Company $CompanyName `
            -ChangePasswordAtLogon $false

        Write-Host "Created user: $FullName" -ForegroundColor Green
    }
    else {
        Write-Host "User already exists: $FullName" -ForegroundColor Yellow
    }

    Add-ADGroupMember -Identity $User.Group -Members $User.Sam -ErrorAction SilentlyContinue
    Write-Host "Added $($User.Sam) to $($User.Group)" -ForegroundColor Cyan
}

Write-Host "`nProfessional AD users and groups were created successfully." -ForegroundColor Magenta