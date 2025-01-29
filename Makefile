DIR = /root/projects/bob/shred-parser
SHRED-RECEIVER = shred-receiver
JITO-PROXY = jito-proxy

help:
	@echo "Please use 'make target' where target is one of"
	@echo " - generate:        Generate a new keypair"
	@echo " - show:            Show the public key from the generated keypair"

generate:
	solana-keygen new --outfile $(DIR)/my_keypair.json

show:
	solana-keygen pubkey $(DIR)/my_keypair.json

start:
	docker-compose up -d

shred:
	docker-compose logs -f $(SHRED-RECEIVER)

jito:
	docker-compose logs -f $(JITO-PROXY)

remove:
	docker stop shred-parser-shred-receiver-1; \
	docker stop shred-parser-jito-proxy-1; \
	docker rm shred-parser-shred-receiver-1; \
	docker rm shred-parser-jito-proxy-1; \
	docker rmi shred-parser-shred-receiver; \
	docker rmi jitolabs/jito-shredstream-proxy
