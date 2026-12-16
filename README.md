# Enterprise Network & Server Hardening

Two linked projects from Spring 2026: Network Security (CSCS 310) and Server Operating Systems (ITM 306).

## Network: multi-layer firewall and redundant VPN
- **FW1-EDGE:** Cisco ASA in transparent mode at the network edge
- **FW2-INTERNAL:** Cisco ASA protecting the DMZ, with default-deny rules
- PAT on the edge router
- **IPsec VPN** with automatic failover to a **GRE tunnel**, using IP SLA tracking (tested)

## Windows Server hardening
- Active Directory accounts and groups created with a **PowerShell** script, 5 users per department
- **Group Policy:** 12-character passwords, 45-day expiry, lockout after 4 failed attempts,
  USB storage blocked except for IT, 10-minute screen lock
- DHCP and DNS, Windows Firewall rules, **LDAPS** on port 636
- **NPS/RADIUS** for administrator VPN access, with a 15-minute idle timeout

## Files
| File | Contents |
|---|---|
| [reports/Network Security Report.pdf](reports/Network%20Security%20Report.pdf) | Topology, addressing, firewall and VPN configuration, failover tests |
| [reports/Windows Server Hardening Report.pdf](reports/Windows%20Server%20Hardening%20Report.pdf) | AD, Group Policy, services and remote access |
| [scripts/Create-AD-Users-Groups.ps1](scripts/Create-AD-Users-Groups.ps1) | Creates the OUs, groups and users (asks for the initial password) |

## Tools
EVE-NG, Cisco Packet Tracer, Cisco ASA, Windows Server, PowerShell
