PSQL ?= psql
DB_USER ?= freecodecamp
DB_NAME ?= salon

.PHONY: help run check

help:
	@echo "Targets: run, check"
	@echo "Override DB_USER/DB_NAME or PSQL if your PostgreSQL setup differs."

run:
	bash salon.sh

check:
	$(PSQL) --username=$(DB_USER) --dbname=$(DB_NAME) -v ON_ERROR_STOP=1 -f verify.sql
