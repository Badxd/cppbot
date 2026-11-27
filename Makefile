.RECIPEPREFIX := >

CPPGRAM_VERSION := 1.0.0
CPPGRAM_URL := https://github.com/Badmunda05/cppgram/releases/download/v$(CPPGRAM_VERSION)/CppGram-$(CPPGRAM_VERSION).tar.gz

CPPGRAM_SHA256 := c0ab597219fa393cedb334e312a9dc4985f315da40d56cb243dcc1b2ad3b196c

DEPS := $(CURDIR)/.deps
PREFIX := $(DEPS)/install
SOURCE := $(DEPS)/cppgram-$(CPPGRAM_VERSION)
ARCHIVE := $(DEPS)/cppgram.tar.gz
JOBS ?= 1

.PHONY: all deps build clean

all: build

deps: $(PREFIX)/.installed

$(PREFIX)/.installed:
>mkdir -p "$(DEPS)"
>curl -fL "$(CPPGRAM_URL)" -o "$(ARCHIVE)"
>echo "$(CPPGRAM_SHA256)  $(ARCHIVE)" | sha256sum -c -
>tar -xzf "$(ARCHIVE)" -C "$(DEPS)"
>cmake -S "$(SOURCE)" -B "$(DEPS)/build" \
>    -DCMAKE_BUILD_TYPE=Release \
>    -DCMAKE_INSTALL_PREFIX="$(PREFIX)" \
>    -DBUILD_TESTING=OFF
>cmake --build "$(DEPS)/build" --parallel $(JOBS)
>cmake --install "$(DEPS)/build"
>touch "$@"

build: deps
>cmake -S . -B build \
>    -DCMAKE_BUILD_TYPE=Release \
>    -DCMAKE_PREFIX_PATH="$(PREFIX)"
>cmake --build build --parallel $(JOBS)

clean:
>rm -rf build .deps
