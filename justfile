export PATH := "./node_modules/.bin:" + env_var("PATH")

default:
	@just --list

compile:
	tsc --build

eslint:
	eslint . .github --cache --cache-location "./target/eslintcache" --cache-strategy content --max-warnings 0

lint-filename:
	ls-lint -config tool-configurations/ls-lint.yml

lint-dependencies:
	depcruise source tool-configurations eslint.config.js packtory.config.js --config tool-configurations/dependency-cruiser.config.js

lint-unused-code:
	knip --config tool-configurations/knip.json
	knip --config tool-configurations/knip.json --production

lint-duplication:
	jscpd source --config tool-configurations/jscpd.json

lint: eslint lint-filename lint-dependencies lint-unused-code lint-duplication

lint-fix:
	eslint --fix . .github

test-unit:
	node --test --test-isolation="none" source/**/*.test.ts

test-unit-property:
	node --test --test-isolation="none" source/**/*.property.ts

test-types:
	tstyche

test: compile test-unit test-unit-property test-types

packtory-dry-run: compile
	packtory publish

packtory-publish: compile
	packtory publish --no-dry-run

release-gate: compile
	github-release-gate
