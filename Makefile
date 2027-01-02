.PHONY: install
install:
	composer update

.PHONY: tests
tests:
	vendor/bin/phpunit

.PHONY: paratest
paratest:
	vendor/bin/paratest

.PHONY: snapshots
snapshots:
	php bin/snapshots

.PHONY: docs
docs:
	printf "# Ruleset 8.2\n\n" > .docs/rulesets/ruleset-8.2.md && vendor/bin/phpcs --standard=ruleset-8.2.xml -e >> .docs/rulesets/ruleset-8.2.md
	printf "# Ruleset 8.3\n\n" > .docs/rulesets/ruleset-8.3.md && vendor/bin/phpcs --standard=ruleset-8.3.xml -e >> .docs/rulesets/ruleset-8.3.md
	printf "# Ruleset 8.4\n\n" > .docs/rulesets/ruleset-8.4.md && vendor/bin/phpcs --standard=ruleset-8.4.xml -e >> .docs/rulesets/ruleset-8.4.md
	printf "# Ruleset 8.5\n\n" > .docs/rulesets/ruleset-8.5.md && vendor/bin/phpcs --standard=ruleset-8.5.xml -e >> .docs/rulesets/ruleset-8.5.md
	printf "# Ruleset 8.6\n\n" > .docs/rulesets/ruleset-8.6.md && vendor/bin/phpcs --standard=ruleset-8.6.xml -e >> .docs/rulesets/ruleset-8.6.md
	printf "# Ruleset next\n\n" > .docs/rulesets/ruleset-next.md && vendor/bin/phpcs --standard=ruleset-next.xml -e >> .docs/rulesets/ruleset-next.md
