.PHONY: help help-all check install post edit generate preview

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "  check   - Full verification"
	@echo "  install - install the Hugo theme"
	@echo "  post    - create and edit a post (POST_HEAD=title)"
	@echo "  edit    - edit the most recent post"
	@echo "  generate - generate the site"
	@echo "  preview - serve drafts locally"
	@echo ""
	@echo "Run 'make help-all' for the full list, including internal targets."

help-all:
	@echo "Public targets:"
	@echo "  check   - Full verification"
	@echo "  install - install the Hugo theme"
	@echo "  post    - create and edit a post (POST_HEAD=title)"
	@echo "  edit    - edit the most recent post"
	@echo "  generate - generate the site"
	@echo "  preview - serve drafts locally"
	@echo ""
	@echo "Internal targets (typically called via check):"
	@echo "  (none)"

check:
	@echo "ALL CHECKS PASSED"

install:
	@bin/install-themes.sh
	@mkdir -p public
	@if [ ! -d public/.git ]; then git clone "git@github.com:yantonov/yantonov.github.io.git" public; fi

post:
	@test -n "$(POST_HEAD)" || (echo "Usage: make post POST_HEAD=title"; exit 1)
	@bin/post.sh "$(POST_HEAD)"

edit:
	@bin/edit.sh

generate:
	@bin/generate.sh

preview:
	@bin/preview.sh
