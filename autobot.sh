LOG_FILE="autobot_log.txt"
exec 2>&1 | tee -a "$LOG_FILE"
fails=()
verify_install(){
	if command -v $1 &> /dev/null; then
		echo -e "\e[32m ----- $1 installed successfully -----\e[0m"
	else
		echo -e "\e[31m $1 installation failed ! \e[0m"
		fails+=($1)
	fi
}

echo -e " Hello there User. Nice to meet you! I am autobot, and I am an automation system that sets up your development environment. Choose from one of the available stacks using the designated letters:\n1. Machine learning (M)\n2. Cybersecurity(C)\n3. Software Engineering (S)"
read STACK
install_ml_stack(){
	sudo apt update && sudo apt upgrade -y
	sudo apt install -y python3 python3-pip python3-venv
	verify_install python3
	verify_install python3-pip
	verify_install python3-venv
	pip3 install numpy pandas matplotlib seaborn scikit-learn
	verify_install numpy
	verify_install pandas
	verify_install matplotlib
	verify_install seaborn
	verify_install scikit-learnpip3
	pip3 install jupyterlab notebook
	verify_install jupyterlab notebook
	sudo apt install -y git
	verify_install git
	pip3 install opencv-python xgboost lightgbm
	verify_install opencv-python
	verify_install xgboost
	verify_install lightgbm
	echo "the uninstalled programs are ${fails[@]}"
	echo "Finished downloading. Your setup environment is ready! "
}
install_cys_stack(){
	 sudo apt update && sudo apt upgrade -y
	 sudo apt install -y git curl wget net-tools
	 verify_install git
	 verify_install curl
	 verify_install wget
	 verify_install net-tools
	 sudo apt install -y nikto dirb sqlmap
	 verify_install nikto
	 verify_install dirb
	 verify_install sqlmap
	 sudo apt install -y python3 python3-pip
	 verify_install python3
	 verify_install python3-pip
	 pip3 install requests scapy pwntools
	 verify_install requests
	 verify_install scapy
	 verify_install pwntools
	 sudo apt install -y metasploit-framework
	 verify_install metasploit-framework
	 sudo apt install -y binwalk foremost steghide
	 verify_install binwalk
	 verify_install foremost
	 verify_install steghide
	 sudo apt install -y wordlists
	 verify_install wordlists
	 echo "Finished downloading. Your setup environment is ready! "
}
install_swe_stack(){
	 sudo apt update && sudo apt upgrade -y
	 sudo apt install -y git curl wget build-essential
	 verify_install git
	 verify_install curl
	 verify_install wget
	 verify_install build-essential
	 curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
	 sudo apt install -y nodejs
	 verify_install nodejs
	 node -v
	 npm -v
	 npm install -g nodemon typescript ts-node eslint prettier
	 verify_install nodemon
	 verify_install typescript
	 verify_install ts-node
	 verify_install eslint
	 verify_install prettier
	 sudo apt install -y python3 python3-pip python3-venv
	 verify_install python3
	 verify_install python3-pip
	 verify_install python3-venv
	 sudo apt install -y postgresql postgresql-contrib mysql-server sqlite3
	 verify_install postgresql
	 verify_install postgresql-contrib
	 verify_install mysql-server
	 verify_install sqlite3
	 sudo apt install -y ca-certificates gnupg
	 verify_install ca-certificates
	 verify_install gnupg
	 curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
	 echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
	 sudo apt update
	 sudo apt install -y docker-ce docker-ce-cli containerd.io
	 verify_install docker-ce
	 verify_install docker-ce-cli
	 verify_install containerd.io
	 sudo usermod -aG docker $USER
         echo "VS Code: Please install the WSL extension in your existing VS Code to connect to this environment."
	 echo "Finished downloading. Your setup environment is ready! "
}
case $STACK in
	M)
		echo -e " Alright machine learning champ. Getting your packages ready...\n "
		install_ml_stack
		;;
	C)
		echo -e " Alright Cyber champ. Getting your packages ready...\n"
		install_cys_stack
		;;
	S)
		echo -e " Alright Dev. Getting your packages ready...\n"
		install_swe_stack
		;;
esac
