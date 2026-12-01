.PHONY: clone-repo clean-repos test test-node22 test-node24 test-deno build lint fmt check

# Tag of the shared test suite; keep in sync with the drizzle-orm version in deno.jsonc and package.json
DRIZZLE_ORM_REF ?= 0.45.4

# Clone Drizzle ORM repo for shared test suite
clone-repo:
	@mkdir -p repos
	@if [ ! -d repos/drizzle-orm ]; then \
		git -c advice.detachedHead=false clone --depth 1 --branch $(DRIZZLE_ORM_REF) https://github.com/drizzle-team/drizzle-orm.git repos/drizzle-orm; \
	else \
		echo "repos/drizzle-orm already exists"; \
	fi

# Remove cloned repositories
clean-repos:
	rm -rf repos/

# Run all tests in Docker
test: test-node22 test-node24 test-deno-2.7 test-deno-2.9

# Run Node + Vitest tests (Drizzle shared suite)
test-node22:
	docker compose run --rm test-node22

test-node24:
	docker compose run --rm test-node24

# Run Deno + Vitest tests (Drizzle shared suite)
test-deno-2.7:
	docker compose run --rm test-deno-2.7

test-deno-2.9:
	docker compose run --rm test-deno-2.9

# Build Docker images
build:
	docker compose build

# Lint code
lint:
	deno lint

# Format code
fmt:
	deno fmt

# Check formatting without modifying
check:
	deno fmt --check
	deno lint

# Publish to JSR (when ready)
publish:
	deno publish
