#!/bin/bash
# Block IPs with 3+ failed SSH logins via /etc/hosts.deny
THRESHOLD=3
journalctl -u ssh --no-pager | grep "Failed password" \
 | grep -oE "from ([0-9]{1,3}\.){3}[0-9]{1,3}" | awk '{print $2}' \
 | sort | uniq -c | while read count ip; do
  if [ "$count" -ge "$THRESHOLD" ] && ! grep -q "$ip" /etc/hosts.deny; then
    echo "sshd: $ip" | sudo tee -a /etc/hosts.deny
    echo "$(date) Blocked $ip ($count failures)" | sudo tee -a /var/log/ssh_block.log
  fi
done
