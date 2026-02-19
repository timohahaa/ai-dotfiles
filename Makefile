TARGETS := $(HOME)/.cursor $(HOME)/.claude $(HOME)/.codex

AGENTS := $(wildcard agents/*.md)
SKILLS := $(shell find skills -type f)

.PHONY: install uninstall list

install:
	@for target in $(TARGETS); do \
		mkdir -p $$target/agents $$target/skills; \
		cp -R agents/* $$target/agents/; \
		cp -R skills/* $$target/skills/; \
	done
	@echo "Installed to ~/.cursor, ~/.claude, ~/.codex"

uninstall:
	@for target in $(TARGETS); do \
		for agent in $(AGENTS); do \
			rm -f $$target/$$agent; \
		done; \
		for skill in $(SKILLS); do \
			rm -f $$target/$$skill; \
		done; \
	done
	@echo "Removed installed files from ~/.cursor, ~/.claude, ~/.codex"

list:
	@echo "Agents:"
	@ls -1 agents/
	@echo "\nSkills:"
	@ls -1 skills/
