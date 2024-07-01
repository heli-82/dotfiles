.PHONY: attach unattach reattach debug
CONF_PATH = $$HOME"/.config"

attach:
	stow -t -v $(CONF_PATH) -S ./
unattach:
	stow -t -v $(CONF_PATH) -D ./
reattach:
	stow -t -v $(CONF_PATH) -R ./
debug:
	sotw -t -v --simulate $(CONF_PATH)
