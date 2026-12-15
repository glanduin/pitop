PREFIX ?= /usr/local

.PHONY: install install-user deps check uninstall

install:
	./install.sh --prefix $(PREFIX)

install-user:
	./install.sh --user

deps:
	./install.sh --deps-only

check:
	bash -n pitop

uninstall:
	rm -f $(PREFIX)/bin/pitop
