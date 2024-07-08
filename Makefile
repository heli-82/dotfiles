.PHONY: attach unattach reattach debug
CONF_PATH = $$HOME"/.config"

attach:
	stow -v -t $(CONF_PATH) -S ./
unattach:
	stow -v -t $(CONF_PATH) -D ./
reattach:
	stow -v -t $(CONF_PATH) -R ./
debug:
	stow -v -t --simulate $(CONF_PATH)
