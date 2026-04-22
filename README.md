# Ansible NetBox VM Provisioning

This repository provisions virtual machines and services in NetBox using Ansible.

It supports:
- Bulk VM, Services and Interfaces creation via looping
- NetBox API integration
- Ansible Vault for secrets
- Makefile-based execution
- Environment-specific variable files

---

## Repository Structure
```bash
.
├── ansible.cfg
├── collections
│   └── ansible_collections
├── group_vars
│   └── all
├── Makefile
├── playbook.yml
├── README.md
├── requirements.yml
├── tasks
│   ├── netbox_create_interfaces.yml
│   ├── netbox_create_services.yml
│   └── netbox_create_vms.yml
└── vars
    └── us-east1
```
---

## Prerequisites

Install the following:

- Ansible >= 2.14
- Python 3
- ansible-galaxy
- Access to NetBox API
- Vault password file configured

---

## Install Dependencies

Install required Ansible collections:

`make install`

Or manually:

`ansible-galaxy collection install -r requirements.yml -p collections --force`

---

## Configuration

### Variables

All VM definitions are stored in folder:

`vars/`

Example:
```yml

datacenter_location: us-east1

vms:
  - name: "{{ datacenter_location }}-prod-infra-nexus01"
    vcpus: 4
    memory: 8000
    disk: 60000

netbox_services:
  - virtual_machine: "{{ datacenter_location }}-prod-infra-nexus01"
    name: node_exporter
    ports: 
    - 9100
    protocol: TCP
    ipaddresses: ""
    description: "Prometheus Node Exporter"

netbox_interfaces:
  - virtual_machine: "{{ datacenter_location }}-prod-infra-nexus01"
    name: eth0
```
---

### Vault

Vault password file:

`~/.secrets/.vaultfile`

---

## Run Playbook

### Using Make

`make run`

Or run with tags for example: 

`make run extras='--tags interfaces'`

### Manual execution
```bash
ansible-playbook playbook.yml \
  --vault-password-file=~/.secrets/.vaultfile
```
---

## Dry Run

Run without changes:

`make dry-run`

or:
```bash
ansible-playbook playbook.yml \
  --check --diff \
  --vault-password-file=~/.secrets/.vaultfile
```
---

## Cleanup

Remove installed collections:

`make clean`

---

## Make Targets
```txt
make install   # Install Ansible collections
make run       # Execute playbook
make dry-run   # Validate changes safely
make clean     # Remove collections
```
---

## What This Playbook Does

For each VM in vars/us-east1/:

- Creates VM in NetBox
- Assigns CPU, memory, disk
- Applies tags
- Sets custom fields
- Optionally assigns IPs and metadata
- Creates services
- Creates interfaces

All operations are idempotent.

---

## Security Notes

- Never commit vault password files
- Always test with --check before production
- Keep secrets outside repository

---

## Future Improvements

- Dynamic IP allocation from NetBox
- Multi-environment support (dev/stage/prod)
- Role-based VM definitions
- CI/CD integration (GitLab pipelines)

---

## Author

[Ibrahim Musayev](https://github.com/Codehunter-py)