REGISTRY     ?= localhost:5432
APP          ?= digital-clearing-house
VERSION      ?= 1.0.0
IMAGE        := $(REGISTRY)/$(APP):$(VERSION)
CHART_DIR    := .
HELM_RELEASE ?= $(APP)
NAMESPACE    ?= default

# ── Docker ───────────────────────────────────────────────────────────────────

.PHONY: docker-build
docker-build:
	docker build \
		-t $(IMAGE) \
		-f ../edc-digital-clearing-house/Dockerfile \
		../edc-digital-clearing-house

.PHONY: docker-push
docker-push:
	docker push $(IMAGE)

.PHONY: docker
docker: docker-build docker-push

# ── Helm ─────────────────────────────────────────────────────────────────────

.PHONY: helm-deps
helm-deps:
	helm dependency update $(CHART_DIR)

.PHONY: build
build: helm-deps
	mkdir -p helm
	helm package $(CHART_DIR) -d helm

.PHONY: install
install: build
	helm upgrade --install $(HELM_RELEASE) helm/*.tgz \
		--namespace $(NAMESPACE) \
		--create-namespace

.PHONY: uninstall
uninstall:
	helm uninstall $(HELM_RELEASE) --namespace $(NAMESPACE) 2>/dev/null || true
	kubectl delete pvc -l app.kubernetes.io/instance=$(HELM_RELEASE) \
		--namespace $(NAMESPACE) 2>/dev/null || true

.PHONY: helm-template
helm-template: helm-deps
	helm template $(HELM_RELEASE) $(CHART_DIR) --namespace $(NAMESPACE)

.PHONY: helm-lint
helm-lint: helm-deps
	helm lint $(CHART_DIR)

.PHONY: clean
clean:
	rm -rf charts helm

# ── Convenience targets ───────────────────────────────────────────────────────

.PHONY: all
all: docker install

.PHONY: reinstall
reinstall: uninstall install
