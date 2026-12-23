#!/bin/bash

# S'arrêter à la première étape en échec
set -e

# Demander une fois le mot de passe sudo et le stocker dans un fichier temporaire
echo "Veuillez entrer le mot de passe sudo :"
read -s SUDO_PASS

# Stocker le mot de passe dans un fichier temporaire avec des permissions sécurisées
ANSIBLE_BECOME_PASS_FILE="$(mktemp)"
trap 'rm -f "$ANSIBLE_BECOME_PASS_FILE"' EXIT
echo "$SUDO_PASS" > "$ANSIBLE_BECOME_PASS_FILE"

# Exécuter les playbooks en utilisant le fichier de mot de passe pour --become-pass-file

ansible-playbook -i inventory.ini install_dependencies.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
ansible-playbook -i inventory.ini install_keepalived.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
ansible-playbook -i inventory.ini install_galera.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
ansible-playbook -i inventory.ini install_glusterfs.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
ansible-playbook -i inventory.ini install_docker.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
ansible-playbook -i inventory.ini install_swarm.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
ansible-playbook -i inventory.ini install_nextcloud.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
#ansible-playbook -i inventory.ini install_k3s.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
#ansible-playbook -i inventory.ini install_nextcloud.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
#ansible-playbook -i inventory.ini install_nextcloud_ingress.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE
#ansible-playbook -i inventory.ini install_trusted_domain.yml --become-password-file $ANSIBLE_BECOME_PASS_FILE

# Le fichier de mot de passe temporaire est supprimé à la sortie (trap)

