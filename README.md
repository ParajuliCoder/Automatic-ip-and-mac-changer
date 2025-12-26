Auto MAC & IP Changer (Bash Script)
    This Bash script automatically changes the MAC address and IP address of a network interface at a fixed time interval.
    It is useful for testing, learning networking concepts, anonymity experiments, and lab environments.
    
Features
    Random MAC address generation (using macchanger)
    Random IP assignment within a specified range
    Runs continuously using a while loop
    Automatically updates every 3 seconds
    Simple and lightweight Bash script
    
Requirements
    Linux OS
    Root / sudo access
    ifconfig (net-tools)
    macchanger
    
Install dependencies
		sudo apt update
		sudo apt install net-tools macchanger -y
    
How It Works
    Brings the network interface down
    Randomizes the MAC address
    Assigns a random IP address
    Brings the interface up
    Repeats every 3 seconds
    
Script Details
    Script name: ip_mac.sh
    Interface: eth0
        IP range: 192.168.1.1 – 192.168.1.254
    Interval: 3 seconds
    
Usage
    git clone https://github.com/yourusername/auto-mac-ip-changer.git
    cd auto-mac-ip-changer
    chmod +x ip_mac.sh
    sudo ./ip_mac.sh

Warning
    Use only on networks you own or have explicit permission to test.
    Unauthorized MAC/IP spoofing may be illegal and can violate network policies, ISP terms, or local laws.
    This script may:
          Disconnect you from the network
          Cause IP conflicts
          Trigger security alerts
          Disrupt network services  
          Use entirely at your own risk.
    The author is not responsible for any damage, misuse, or legal consequences arising from the use of this script.For educational and lab environments only.
Author
Anish Parajuli
Cybersecurity | Linux | Networking






    
