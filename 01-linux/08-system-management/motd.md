# MOTD - Message of the Day

MOTD means **Message of the Day**. It is a message displayed to users after a successful login, on the console or through SSH.

It is used to inform users, show warnings, display system information, and support compliance requirements.

## Uses of MOTD
- Welcome message
- Legal or security warnings
- Maintenance information
- System information
- Security reminders
- Compliance messages

## Types of MOTD

### 1. Static MOTD
- Stored in `/etc/motd`
- Fixed text
- Same message for all users

### 2. Dynamic MOTD
- Generated at login time, so it can show current information like hostname, date, disk usage, or load.
- On Debian/Ubuntu, executable scripts in `/etc/update-motd.d/` run at login and their output is combined.
- On Amazon Linux and other systemd systems, message fragments can be placed in `/etc/motd.d/`. All files in that directory are read and displayed.

## Related Files

- `/etc/motd` - displayed after login
- `/etc/issue` - displayed before login on the local console
- `/etc/issue.net` - pre-login message for network logins like Telnet

For SSH, the pre-login banner is configured with the `Banner` setting in `sshd_config`. SSH does not automatically use `/etc/issue.net`.

## Hands-on Commands

```bash
# View the current MOTD
cat /etc/motd

# List MOTD fragments, if the directory exists
ls -l /etc/motd.d

# Edit the static MOTD
sudo nano /etc/motd
```

### Static fragment example - Amazon Linux / systemd systems

```bash
sudo tee /etc/motd.d/30-custom > /dev/null <<MOTD_EOF
Welcome to $(hostname -f)
Authorised users only. All activity may be monitored.
MOTD_EOF

sudo chmod 644 /etc/motd.d/30-custom
cat /etc/motd.d/30-custom
```

Here `$(hostname -f)` is expanded when the file is created, so the hostname becomes fixed text in the file.

### Dynamic script example - Debian/Ubuntu

```bash
sudo tee /etc/update-motd.d/99-custom > /dev/null <<'MOTD_EOF'
#!/bin/sh
echo "Welcome to $(hostname -f)"
echo "Date: $(date)"
echo "Authorised users only."
MOTD_EOF

sudo chmod +x /etc/update-motd.d/99-custom
```

Here the script runs at every login, so hostname and date are generated fresh each time. The script must be executable, which is why `chmod +x` is needed.

## Important Notes
- Take a backup before editing MOTD files on a production server.
- Do not put sensitive information in MOTD, because every user who logs in can see it.
- Test by logging out and logging in again, or by opening a new SSH session.

## Interview one-liner
"MOTD is the Message of the Day shown after a successful Linux login. It can be static text in /etc/motd, fragments in /etc/motd.d, or dynamic scripts in /etc/update-motd.d on Debian/Ubuntu, and it is used for welcome, warning, maintenance, and compliance messages. /etc/issue is shown before login."

## Quick self-check
1. What is the difference between `/etc/motd` and `/etc/issue`?
2. What is the difference between static and dynamic MOTD?
3. On Debian/Ubuntu, where are dynamic MOTD scripts kept, and what permission do they need?

## Flowchart

```mermaid
flowchart TD
    A["User connects"] --> B["Pre-login banner: /etc/issue or SSH Banner"]
    B --> C["User logs in successfully"]
    C --> D["System reads MOTD"]
    D --> E["Static text or dynamic script output"]
    E --> F["Message displayed"]
    F --> G["Shell prompt"]
```
