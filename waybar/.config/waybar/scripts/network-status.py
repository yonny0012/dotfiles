#!/usr/bin/env python3
import subprocess
import json

def main():
    try:
        active_out = subprocess.check_output(
            ["nmcli", "-t", "-f", "NAME,TYPE,DEVICE", "connection", "show", "--active"],
            universal_newlines=True
        )
        
        wifi_ssid = ""
        ethernet_conn = ""
        is_wifi_connected = False
        is_ethernet_connected = False
        has_vpn = False
        
        for line in active_out.strip().split("\n"):
            if not line:
                continue
            parts = line.split(":")
            if len(parts) >= 3:
                name, dtype, dev = parts[0], parts[1], parts[2]
                if dtype in ["wireguard", "vpn", "tun", "tap"] or "proton" in name.lower() or "proton" in dev.lower() or "dummy" in dtype:
                    if "proton" in name.lower() or "proton" in dev.lower() or dtype in ["wireguard", "vpn", "tun", "tap"]:
                        has_vpn = True
                elif dtype == "802-11-wireless" or dev.startswith("wl"):
                    is_wifi_connected = True
                    wifi_ssid = name
                elif dtype == "802-3-ethernet" or dev.startswith("eth") or dev.startswith("en"):
                    is_ethernet_connected = True
                    ethernet_conn = name
                    
        res = {}
        if has_vpn:
            if is_wifi_connected:
                res = {
                    "text": f"󰖩 {wifi_ssid}",
                    "tooltip": f"Wi-Fi: {wifi_ssid} (VPN Activa)",
                    "class": ["wifi", "vpn-active"]
                }
            elif is_ethernet_connected:
                res = {
                    "text": "󰈀 Ethernet",
                    "tooltip": "Ethernet (VPN Activa)",
                    "class": ["ethernet", "vpn-active"]
                }
            else:
                res = {
                    "text": "󰌆 VPN",
                    "tooltip": "Conexión VPN Activa",
                    "class": ["vpn-active"]
                }
        elif is_wifi_connected:
            res = {
                "text": f"󰖩 {wifi_ssid}",
                "tooltip": f"Wi-Fi: {wifi_ssid}",
                "class": ["wifi"]
            }
        elif is_ethernet_connected:
            res = {
                "text": "󰈀 Ethernet",
                "tooltip": f"Ethernet: {ethernet_conn}",
                "class": ["ethernet"]
            }
        else:
            res = {
                "text": "󰖪 Desconectado",
                "tooltip": "Sin conexión",
                "class": ["disconnected"]
            }
            
        print(json.dumps(res))
    except Exception as e:
        print(json.dumps({"text": "󰖪 Error", "tooltip": str(e)}))

if __name__ == "__main__":
    main()
