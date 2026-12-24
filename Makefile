WANGC  ?= wangc
PREFIX ?= $(HOME)/.local/bin

.PHONY: all build install test clean

all: build

build:
	$(WANGC) build --strip src/wenv.wg -o wenv

install: build
	mkdir -p $(PREFIX)
	cp wenv $(PREFIX)/wenv

clean:
	rm -f wenv

test: build
	@sh tests/smoke.sh
