# -----------------------------
# BEELINE BENCHMARKING MAKEFILE
# -----------------------------

# Variables
PYTHON := python3
PIP := pip3
BACKEND := backend
FRONTEND := frontend
INGESTION := ingestion
ALEMBIC := backend/alembic
DOCKER_COMPOSE := docker-compose

# -------------------------------------
# ENVIRONMENT & INSTALLATION
# -------------------------------------

.PHONY: install
install:
	@echo "==> Installing backend dependencies..."
	cd $(BACKEND) && $(PIP) install -r requirements.txt
	@echo "==> Installing frontend dependencies..."
	cd $(FRONTEND) && npm install
	@echo "Installation completed."

.PHONY: install-backend
install-backend:
	cd $(BACKEND) && $(PIP) install -r requirements.txt

.PHONY: install-frontend
install-frontend:
	cd $(FRONTEND) && npm install

# -------------------------------------
# DEVELOPMENT SERVERS
# -------------------------------------

.PHONY: dev-backend
dev-backend:
	cd $(BACKEND) && uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

.PHONY: dev-frontend
dev-frontend:
	cd $(FRONTEND) && npm run dev

.PHONY: dev
dev:
	$(DOCKER_COMPOSE) up --build

# -------------------------------------
# DOCKER COMMANDS
# -------------------------------------

.PHONY: build
build:
	$(DOCKER_COMPOSE) build

.PHONY: up
up:
	$(DOCKER_COMPOSE) up

.P
