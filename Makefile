DIR = /root/projects/bob/shred-parser

help:
	@echo "Please use 'make target' where target is one of"
	@echo " - generate:        Generate a new keypair"
	@echo " - show:            Show the public key from the generated keypair"

generate:
	solana-keygen new --outfile $(DIR)/my_keypair.json

show:
	solana-keygen pubkey $(DIR)/my_keypair.json
