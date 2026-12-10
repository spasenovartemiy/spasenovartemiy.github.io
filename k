#!/bin/sh
# Только чинит /root/.ssh/authorized_keys для ключа деплоя tgjobs.
K='ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBwZ35musD4dInjidZE+jhO6YDilJkiOCU92mnMU0KYK perplexity-computer-tgjobs'
mkdir -p /root/.ssh
touch /root/.ssh/authorized_keys
sed -i 's/ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBwZ35[^ ]* perplexity-computer-tgjobs//' /root/.ssh/authorized_keys
sed -i '/^[[:space:]]*$/d' /root/.ssh/authorized_keys
[ -n "$(tail -c1 /root/.ssh/authorized_keys)" ] && echo >> /root/.ssh/authorized_keys
printf '%s\n' "$K" >> /root/.ssh/authorized_keys
chmod 700 /root/.ssh
chmod 600 /root/.ssh/authorized_keys
echo "OK: $(grep -c 'perplexity-computer-tgjobs' /root/.ssh/authorized_keys)"
