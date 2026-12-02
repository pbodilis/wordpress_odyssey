PHP_FILES = find . -path ./vendor -prune -o -name '*.php' -print

.PHONY: ci lint phpstan

## Run all checks
ci: lint phpstan

## Check PHP syntax of every theme file
lint:
	@$(PHP_FILES) | while read -r file; do php -l "$$file" > /dev/null || exit 1; done
	@echo "lint: OK"

## Run static analysis
phpstan:
	@vendor/bin/phpstan analyse --no-progress --memory-limit=1G
