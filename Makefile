.DEFAULT_GOAL := help

.PHONY: help

# Builds use Forge when it is on PATH (the buildlib forge tool installs it),
# and plain cargo otherwise.
CARGO ?= $(if $(shell command -v forge 2>/dev/null),forge,cargo)
help:
	@printf '%s\n' 'make test: run the test suite' 'make clean: remove local build outputs'

.PHONY: test
test:
	$(CARGO) test
	$(CARGO) test --no-default-features
	$(CARGO) test --no-default-features --features=async

.PHONY: clean
clean:
	@for artifact in ./target; do \
	  if test -L "$$artifact" || { test -e "$$artifact" && ! test -d "$$artifact"; }; then \
	    printf 'make clean: %s must be a local build directory\n' "$$artifact" >&2; exit 1; \
	  fi; \
	done
	rm -rf -- ./target
