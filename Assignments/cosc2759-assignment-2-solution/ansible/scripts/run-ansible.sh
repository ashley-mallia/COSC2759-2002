#!/bin/bash
set +ex

echo "web:" > inventory.yml
echo "  hosts:" >> inventory.yml
echo "    $(cd ../../infra && terraform output web_public_ip):" >> inventory.yml
echo "db:" >> inventory.yml
echo "  hosts:" >> inventory.yml
echo "    $(cd ../../infra && terraform output db_public_ip):" >> inventory.yml


ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -v -i inventory.yml \
-e 'record_host_keys=True' \
-u ec2-user --private-key /tmp/keys/ec2-key ../playbook.yml \
-e  "db_ip=$(cd ../../infra && terraform output db_public_ip)" 

