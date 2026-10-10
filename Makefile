UUID = allow-gnome-screenshot@siddh.me
ZIP = $(UUID).shell-extension.zip

.PHONY: all pack install clean

all: pack

pack:
	gnome-extensions pack $(UUID)

install: pack
	gnome-extensions install --force $(ZIP)

clean:
	rm -f $(ZIP)
