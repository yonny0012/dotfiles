#!/usr/bin/env python3
import subprocess
import json

def main():
    try:
        output = subprocess.check_output(
            ["nmcli", "-t", "-f", "NAME,TYPE,DEVICE", "connection", "show", "--active"],
            universal_newlines=True
        )
        
        has_vpn = False
        vpn_name = ""
        
        for line in output.strip().split("\n"):
            if not line:
                continue
            parts = line.split(":")
            if len(parts) >= 3:
                name, dtype, dev = parts[0], parts[1], parts[2]
                if dtype in ["wireguard", "vpn", "tun", "tap"] or "proton" in name.lower() or "proton" in dev.lower():
                    has_vpn = True
                    vpn_name = name
                    
        if has_vpn:
            res = {
                "text": "󰌆 VPN",
                "alt": "connected",
                "tooltip": f"ProtonVPN: {vpn_name}",
                "class": ["connected"]
            }
            print(json.dumps(res))
        else:
            res = {
                "text": "",
                "alt": "disconnected",
                "tooltip": "VPN Desconectada",
                "class": ["disconnected"]
            }
            print(json.dumps(res))
            
    except Exception as e:
        res = {
            "text": "󰌆 err",
            "tooltip": f"Error: {str(e)}",
            "class": ["error"]
        }
        print(json.dumps(res))

if __name__ == "__main__":
    main()
