#!/bin/sh
sudo apt-get update
sudo apt-get install -y wget software-properties-common
wget -q "https://packages.microsoft.com/config/ubuntu/$(lsb_release -rs)/packages-microsoft-prod.deb"
sudo dpkg -i packages-microsoft-prod.deb
sudo apt-get update
sudo apt-get install -y powershell
pwsh -Command 'Install-Module SQLServer -RequiredVersion 22.0.59 -Force'
pwsh -Command 'Install-Module Az.AnalysisServices -Repository PSGallery -Force'
pwsh -Command 'Install-Module -Name MicrosoftPowerBIMgmt.Profile -Repository PSGallery -Force'
pwsh -Command 'Install-Module -Name Az.Storage -Repository PSGallery -Force'
