#!/bin/bash
apt install gh -qy
gh auth login
gh auth refresh -h github.com -s admin:public_key
gh auth refresh -h github.com -s admin:ssh_signing_key
gh ssh-key add ~/.ssh/id_rsa.pub --type signing
echo 'done'
