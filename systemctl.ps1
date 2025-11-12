
Write-Host "
                        __                         __  .__      _____              __________  _________
  _________.__. _______/  |_  ____   _____   _____/  |_|  |   _/ ____\___________  \______   \/   _____/
 /  ___<   |  |/  ___/\   __\/ __ \ /     \_/ ___\   __\  |   \   __\/  _ \_  __ \  |     ___/\_____  \ 
 \___ \ \___  |\___ \  |  | \  ___/|  Y Y  \  \___|  | |  |__  |  | (  <_> )  | \/  |    |    /        \
/____  >/ ____/____  > |__|  \___  >__|_|  /\___  >__| |____/  |__|  \____/|__|     |____|   /_______  /
     \/ \/         \/            \/      \/     \/                                                   \/ 
"
[int]$elecion = Read-Host "
@-1. Ver servicios 
@-2. service [start and stop]
@-3. Buscar servicio
@-4. Abrir excel
@-5. instalar extenciones
@-6. instalar ModHeader con perfiles
@-0. salir 

"

do {
    switch ($elecion) {
    
        1 { 
            [string]$elecionService = Read-Host " 
        ALL[A]
        Running[Y] 
        Stopped[N]
        "
            switch ($elecionService) {
                "Y" { 
                    Get-Service | Where-Object { $_.Status -eq 'Running' }
                }
                "N" {
                    Get-Service | Where-Object { $_.Status -eq 'Stopped' }
                }
                "A" {
                    Get-Service
                }
                Default { "selecione Y, N o A" }
            }
        
        }
        2 {
            $service = Read-Host "
        start[Y] 
        Stop[N]
        "
            switch ($service) {
                "Y" {
                    $yes = Read-Host "Servicio a iniciar [Running]"
                    $sas = Get-Service -Name $yes 
                    if ($sas.Status -eq "Running") {
                        Write-Host "El servicio ya esta corriendo [Running]"
                        break
                    }
                    Start-Service -Name $yes
                    Write-Host "Servicio $yes corriendo [Running]"
                }
                "N" {
                    $not = Read-Host "Servicio a detener [Stopped]"
                    $sas = Get-Service -Name $not 
                    if ($sas.Status -eq "Stopped") {
                        Write-Host "El servicio ya esta detenido [Stopped]"
                        break
                    }
                    Stop-Service -Name $not
                    Write-Host "Servicio $yes detenido [Stopped]"
                }
                Default { "selecione Y o N" }
            }
        }
    
        3 {
            $search = Read-Host "Nombres de servicio que comienzan por ¿ ?"
            Get-Service "$search*"
        }
        4 {
            Start-Process -FilePath "C:\Program Files\Microsoft Office\root\Office16\excel.exe"
        }
        5 {
            [string]$extensionId = Read-Host "introduzca extencion a installar"
            [switch]$info
       
        
            $InformationPreference = "Continue"
        
            if (!($extensionId)) {
        
                $result = "No Extension ID"
            }
            else {
                Write-Information "ExtensionID = $extensionID"
                $extensionId = "$extensionId;https://clients2.google.com/service/update2/crx"
                $regKey = "HKLM:\SOFTWARE\Policies\Google\Chrome\ExtensionInstallForcelist"
                if (!(Test-Path $regKey)) {
                    New-Item $regKey -Force
                    Write-Information "Created Reg Key $regKey"
                }
        
                $extensionsList = New-Object System.Collections.ArrayList
                $number = 0
                $noMore = 0
                do {
                    $number++
                    Write-Information "Pass : $number"
                    try {
                        $install = Get-ItemProperty $regKey -name $number -ErrorAction Stop
                        $extensionObj = [PSCustomObject]@{
                            Name  = $number
                            Value = $install.$number
                        }
                        $extensionsList.add($extensionObj) | Out-Null
                        Write-Information "Extension List Item : $($extensionObj.name) / $($extensionObj.value)"
                    }
                    catch {
                        $noMore = 1
                    }
                }
                until($noMore -eq 1)
                $extensionCheck = $extensionsList | Where-Object { $_.Value -eq $extensionId }
                if ($extensionCheck) {
                    $result = "Extension Already Exists"
                    Write-Information "Extension Already Exists"
                }
                else {
                    $newExtensionId = $extensionsList[-1].name + 1
                    New-ItemProperty HKLM:\SOFTWARE\Policies\Google\Chrome\ExtensionInstallForcelist -PropertyType String -Name $newExtensionId -Value $extensionId
                    $result = "Installed"
                }
            }
            $result
       
            #Start-Process chrome.exe '--new-window https://chromewebstore.google.com'
        }
        6 { 
            function Test-IsAdmin {
                $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
                $principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
                return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
            }
            if (Test-IsAdmin -eq true) {
                [string]$extensionId = "idgpnmonknjnojddfkpgkljpfnnfcklj"
                [switch]$info    
                $InformationPreference = "Continue"
        
                if (!($extensionId)) {
        
                    $result = "No Extension ID"
                }
                else {
                    Write-Information "ExtensionID = $extensionID"
                    $extensionId = "$extensionId;https://clients2.google.com/service/update2/crx"
                    $regKey = "HKLM:\SOFTWARE\Policies\Google\Chrome\ExtensionInstallForcelist"
                    if (!(Test-Path $regKey)) {
                        New-Item $regKey -Force
                        Write-Information "Created Reg Key $regKey"
                    }
        
                    $extensionsList = New-Object System.Collections.ArrayList
                    $number = 0
                    $noMore = 0
                    do {
                        $number++
                        try {
                            $install = Get-ItemProperty $regKey -name $number -ErrorAction Stop
                            $extensionObj = [PSCustomObject]@{
                                Name  = $number
                                Value = $install.$number
                            }
                            $extensionsList.add($extensionObj) | Out-Null
                        }
                        catch {
                            $noMore = 1
                        }
                    }
                    until($noMore -eq 1)
                    $extensionCheck = $extensionsList | Where-Object { $_.Value -eq $extensionId }
                    if ($extensionCheck) {
                        $result = "Extension Already Exists"
                        Write-Information "Extension Already Exists"
                    }
                    else {
                        $newExtensionId = $extensionsList[-1].name + 1
                        New-ItemProperty HKLM:\SOFTWARE\Policies\Google\Chrome\ExtensionInstallForcelist -PropertyType String -Name $newExtensionId -Value $extensionId
                        Write-Host = "Installed"
                    }
                    $exists = Get-ItemProperty -Path $regKey | ForEach-Object { $_.PSObject.Properties.Value } | Where-Object { $_ -like "$extensionId*" }
                    if ($exists) {
                        get-childitem C:\Users\Lenovo\AppData\Local\Google\Chrome\"User Data"\Default\Extensions
                        Copy-Item -Path "C:\Users\Lenovo\Videos\PS\idgpnmonknjnojddfkpgkljpfnnfcklj" -Destination "C:\Users\Lenovo\AppData\Local\Google\Chrome\User Data\Default\Local Extension Settings" -Recurse -Force 

                        if (Test-Path "C:\Users\Lenovo\Videos\PS\idgpnmonknjnojddfkpgkljpfnnfcklj") {
                            Write-Host "copia completada"
                        }
                        else {
                            Write-Host "error en copiar los datos"
                        }
                        get-childitem C:\Users\Lenovo\AppData\Local\Google\Chrome\"User Data"\Default\Extensions
                    }
                }
            }
            else {
                Write-Host "Ejecute powershell con permisos de administrador"
            }
        }
        0{
            Write-Host "Exiting menu. Goodbye!"
        }
        default {
            Write-Warning "Invalid input. Please try again."
            Start-Sleep -Seconds 1
        }

    }    
} until ($elecion -eq "0")

