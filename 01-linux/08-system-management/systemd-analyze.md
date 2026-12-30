# systemd-analyze Command

`systemd-analyze` is a diagnostic and performance-analysis tool provided by systemd.

Its main purpose is to measure boot time, identify slow systemd services, and analyse system dependencies.

## It helps an admin understand
- How long the system takes to boot
- Which services delay the startup
- CPU usage statistics during boot
- The critical path of the boot sequence
- systemd unit tree and relationships
- Security information about units

Amazon Linux 2023 uses systemd 252+, so `systemd-analyze` is fully available and works the same as on other modern systemd systems.

## Functions
- Measure system boot time
- Show critical services slowing down boot
- Show the dependency tree
- Verify and analyse unit files
- Create a full SVG boot chart
- Generate security information

## Common Commands

```bash
# Show total boot time
systemd-analyze

# Same as above, explicit form
systemd-analyze time

# Which services took the most time during boot
systemd-analyze blame

# Which chain of services delayed the boot, and why we waited for them
systemd-analyze critical-chain

# Create a full SVG boot chart
systemd-analyze plot > boot-chart.svg

# Security check for all services
systemd-analyze security

# Security check for one service
systemd-analyze security sshd.service

# Show or set the systemd log level
systemd-analyze log-level

# Dump the full systemd state
systemd-analyze dump
```

## Important Notes
- The command name is `systemd-analyze` with a hyphen. It is not `systemd - analyze`.
- To see boot time, use `systemd-analyze` or `systemd-analyze time`.
- `blame` shows how long each service took. `critical-chain` shows the chain that actually delayed the boot.

## Interview one-liner
"systemd-analyze is a systemd diagnostic tool used to measure boot time, find slow services with blame, check the boot critical chain, create an SVG boot chart, and review service security."

## Quick self-check
1. What is the difference between `systemd-analyze blame` and `systemd-analyze critical-chain`?
2. Which command creates an SVG boot chart, and why is it useful?
3. How do you check the security of only the SSH service?

## Flowchart

```mermaid
flowchart TD
    A["Boot is slow"] --> B["systemd-analyze time"]
    B --> C["systemd-analyze blame"]
    C --> D["systemd-analyze critical-chain"]
    D --> E["Find the slow service"]
    E --> F["Fix or optimise the service"]
    F --> G["Reboot and check again"]
```
