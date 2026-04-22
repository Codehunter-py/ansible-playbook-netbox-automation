# Default target
.DEFAULT_GOAL := run

# Variables
COLLECTIONS_PATH=collections
PLAYBOOK=playbook.yml
VAULT_FILE=$(HOME)/.secretfile
extras?=

# Install collections
install:
	ansible-galaxy collection install -r requirements.yml -p $(COLLECTIONS_PATH) --force

# Run playbook
run:
	ansible-playbook $(PLAYBOOK) --vault-password-file=$(VAULT_FILE) $(extras)

# Full run (install + execute)
all: install run

# Dry run
dry-run:
	ansible-playbook $(PLAYBOOK) --vault-password-file=$(VAULT_FILE) --check --diff

clean:
	rm -rf $(COLLECTIONS_PATH)