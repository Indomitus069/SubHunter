#!/bin/bash
# create bug folder
mkdir ~/bug

#give execution permission  subhunter
chmod +x subhunter

#copy subhunter  bin
sudo cp subhunter /bin/subhunter


# install asset-finder
go install github.com/mnomnom/assetfinder@latest
# install sub-finder
go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest


# install Recce
git clone https://github.com/unstabl3/recce.git
mv extra.sh recce/install.sh
chmod +x recce/recce.py
bash recce/install.sh

# install Takeover
git clone https://github.com/m4ll0k/takeover.git
python3 takeover/setup.py install
