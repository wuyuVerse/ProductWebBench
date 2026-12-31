.PHONY: install validate export verify lint clean

install:            ## editable install
	python3 -m pip install -e ".[dev]"

validate:           ## schema-check all 400 frozen tasks
	pwb validate-tasks tasks

export:             ## export the suite as Harbor task directories: make export OUT=path
	pwb export-harbor-tasks --output-root "$(OUT)"

verify:             ## re-verify captured states: make verify TASKS=... SPECS=... STATES=...
	pwb verify-submission --tasks "$(TASKS)" --specs "$(SPECS)" --states-root "$(STATES)"

lint:
	ruff check productwebbench

clean:
	rm -rf __pycache__ .pytest_cache .ruff_cache
