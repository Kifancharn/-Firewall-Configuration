# Task 02 – UFW Firewall Configuration

## 1. Project Overview

This project demonstrates the configuration of a host-based firewall using **UFW (Uncomplicated Firewall)** on Ubuntu 24.04.1 LTS running under WSL2.

The objective is to configure firewall policies, allow and deny specific network ports, and verify the applied rules.

## 2. Objectives

- Install and configure UFW.
- Enable the firewall.
- Set default incoming and outgoing policies.
- Allow SSH traffic on port 22.
- Deny HTTP traffic on port 80.
- Configure at least two additional firewall rules.
- Verify firewall status and rules.
- Automate configuration using a Bash script.

## 3. Firewall Rules

| Port | Service | Action | Reason |
|---|---|---|---|
| 22/TCP | SSH | ALLOW | Permit SSH traffic through the firewall |
| 80/TCP | HTTP | DENY | Block incoming unencrypted HTTP traffic |
| 443/TCP | HTTPS | ALLOW | Permit secure HTTPS traffic |
| 23/TCP | Telnet | DENY | Block insecure Telnet traffic |

The rules are configured for both IPv4 and IPv6.

## 4. Default Firewall Policies

- Incoming traffic: DENY
- Outgoing traffic: ALLOW
- Routed traffic: DISABLED

These policies follow the principle of allowing only explicitly permitted incoming connections.

## 5. Configuration Script

The project includes `ufw_configuration.sh`, which automates the firewall configuration.

Execute the script using:

```bash
chmod +x ufw_configuration.sh
./ufw_configuration.sh
```

## 6. Verification

The firewall configuration was verified using:

```bash
ufw status verbose
ufw status numbered
```

The output confirmed:

- UFW status: Active
- Incoming policy: Deny
- Outgoing policy: Allow
- SSH port 22: Allowed
- HTTP port 80: Denied
- HTTPS port 443: Allowed
- Telnet port 23: Denied

## 7. Traffic Testing

A temporary Python HTTP server was started on port 80:

```bash
python3 -m http.server 80 --bind 0.0.0.0
```

A local request to `http://127.0.0.1:80` returned **HTTP 200 OK**, confirming that the local server was working.

A Windows-to-WSL connection test using `Test-NetConnection` against the WSL IP address on port 80 returned `TcpTestSucceeded: False`.

**Testing limitation:** WSL2 uses virtual networking and a Hyper-V firewall layer. Therefore, the failed Windows-to-WSL connection cannot be attributed exclusively to UFW. The local HTTP test also does not demonstrate that an external incoming connection was blocked by UFW.

## 8. Environment

- Operating System: Ubuntu 24.04.1 LTS
- Environment: Windows 11 with WSL2
- Firewall: UFW 0.36.2
- Python: 3.12.3
- Shell: Bash

## 9. Project Structure

```text
Task-02-UFW-Firewall-Configuration/
├── README.md
├── ufw_configuration.sh
└── screenshots/
    ├── ufw_rules.png
    └── ufw_status_verbose.png
```

## 10. Learning Outcomes

- Understanding host-based firewall configuration.
- Applying default firewall policies.
- Managing inbound traffic using UFW.
- Understanding TCP port-based firewall rules.
- Automating firewall configuration with Bash.
- Verifying firewall policies.
- Recognizing WSL2 networking and Hyper-V firewall limitations.
