# Monitoring Script for "test" Process

## 📄 Description
Bash script that monitors the process `test` on Linux and performs the following:
- Runs automatically at system startup (via systemd timer)
- Executes every minute
- If the process is running, sends an HTTPS request to `https://test.com/monitoring/test/api`
- Logs restarts and server unavailability to `/var/log/monitoring.log`

---

## 🛠 Installation

1. Copy script and unit files:
   ```bash
   sudo cp monitor_test.sh /usr/local/bin/
   sudo chmod +x /usr/local/bin/monitor_test.sh

   sudo cp systemd/monitor_test.service /etc/systemd/system/
   sudo cp systemd/monitor_test.timer /etc/systemd/system/
   ```

2. Reload and enable timer:
   ```bash
   sudo systemctl daemon-reload
   sudo systemctl enable monitor_test.timer
   sudo systemctl start monitor_test.timer
   ```

3. Check status:
   ```bash
   systemctl status monitor_test.timer
   ```

4. View logs:
   ```bash
   tail -f /var/log/monitoring.log
   ```

---

## 🧰 Requirements
- Linux system with `systemd`
- `curl` installed

---

## 🧾 License
MIT License
