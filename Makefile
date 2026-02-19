CURSOR_DIR := $(HOME)/.cursor
CLAUDE_DIR := $(HOME)/.claude
CODEX_DIR  := $(HOME)/.codex

AGENTS := $(wildcard agents/*.md)
SKILLS := $(shell find skills -type f)
SKILL_DIRS := $(wildcard skills/*)

.PHONY: install install-cursor install-claude install-codex \
        uninstall uninstall-cursor uninstall-claude uninstall-codex list

define do_install
	mkdir -p $(1)/agents $(1)/skills
	cp -R agents/* $(1)/agents/
	cp -R skills/* $(1)/skills/
	@echo "Installed to $(1)"
endef

define do_uninstall
	@for agent in $(AGENTS); do rm -f $(1)/$$agent; done
	@for skill_dir in $(SKILL_DIRS); do rm -rf $(1)/$$skill_dir; done
	@echo "Removed from $(1)"
endef

install-cursor:
	$(call do_install,$(CURSOR_DIR))

install-claude:
	$(call do_install,$(CLAUDE_DIR))

install-codex:
	$(call do_install,$(CODEX_DIR))

install: install-cursor install-claude install-codex

uninstall-cursor:
	$(call do_uninstall,$(CURSOR_DIR))

uninstall-claude:
	$(call do_uninstall,$(CLAUDE_DIR))

uninstall-codex:
	$(call do_uninstall,$(CODEX_DIR))

uninstall: uninstall-cursor uninstall-claude uninstall-codex

list:
	@echo "Agents:"
	@ls -1 agents/
	@echo "\nSkills:"
	@ls -1 skills/
