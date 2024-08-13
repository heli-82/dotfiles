.PHONY: attach unattach reattach debug clear
CONF_PATH = $$HOME"/.config"

zoxide_nushell_integration = nushell/zoxide.nu

nushell/zoxide.nu:
	zoxide init nushell > nushell/zoxide.nu

clear: unattach
	rm $(zoxide_nushell_integration)
attach: $(zoxide_nushell_integration)
	stow -v -t $(CONF_PATH) -S ./
unattach:
	stow -v -t $(CONF_PATH) -D ./
reattach: $(zoxide_nushell_integration)
	stow -v -t $(CONF_PATH) -R ./
debug:
	stow -v -t --simulate $(CONF_PATH)
