FVM_DART_BIN := $(HOME)/fvm/versions/3.47.9/bin/cache/dart-sdk/bin
ifneq ($(wildcard $(FVM_DART_BIN)/dart),)
export PATH := $(FVM_DART_BIN):$(HOME)/.pub-cache/bin:$(PATH)
else
export PATH := $(HOME)/.pub-cache/bin:$(PATH)
endif

NETLIFY_SITE_ID ?= dc93977a-2570-4510-aeca-8d110af14f62
NETLIFY_SITE_URL ?= https://klaiber.app
DEPLOY_MESSAGE ?= Deploy klaiber.app Jaspr static site

.PHONY: help deps analyze build verify serve deploy_preview deploy verify_live clean

help:
	@printf "klaiber.app (Jaspr) targets\n\n"
	@printf "  make deps            Install Dart dependencies\n"
	@printf "  make analyze         Run build_runner and dart analyze\n"
	@printf "  make build           Build static Jaspr site into build/jaspr/\n"
	@printf "  make verify          Verify generated static HTML, SEO files, and assets\n"
	@printf "  make serve           Run local Jaspr dev server\n"
	@printf "  make deploy_preview  Build and publish draft deploy to Netlify\n"
	@printf "  make deploy          Build and publish production to klaiber.app\n"
	@printf "  make verify_live     Check live klaiber.app endpoints\n"
	@printf "  make clean           Remove build artifacts\n"

deps:
	dart pub get

analyze:
	dart run build_runner build
	dart analyze

build:
	jaspr build --sitemap-domain=$(NETLIFY_SITE_URL)

verify:
	@test -f build/jaspr/index.html
	@test -f build/jaspr/privacy/index.html || test -f build/jaspr/privacy.html
	@test -f build/jaspr/sitemap.xml
	@test -f build/jaspr/robots.txt
	@test -f build/jaspr/llms.txt
	@test -f build/jaspr/site.webmanifest
	@test -f build/jaspr/favicon.svg
	@test -f build/jaspr/images/tastebuddy_icon.png
	@test -f build/jaspr/images/tastebuddy_preview.webp
	@test -f build/jaspr/images/og-klaiber-tastebuddy.jpg
	@grep -q 'https://taste-buddy.app' build/jaspr/index.html
	@grep -q 'property="og:title"' build/jaspr/index.html
	@grep -q 'application/ld+json' build/jaspr/index.html
	@grep -q 'https://klaiber.app/' build/jaspr/index.html
	@grep -q 'https://klaiber.app/privacy/' build/jaspr/privacy/index.html
	@! grep -q 'main.client.dart.js' build/jaspr/index.html
	@! grep -q 'main.client.dart.js' build/jaspr/privacy/index.html
	@printf "verify ok: build/jaspr ready\n"

serve:
	jaspr serve

deploy_preview: build verify
	netlify deploy \
		--site "$(NETLIFY_SITE_ID)" \
		--dir build/jaspr \
		--message "$(DEPLOY_MESSAGE)"

deploy: build verify
	netlify deploy \
		--prod \
		--site "$(NETLIFY_SITE_ID)" \
		--dir build/jaspr \
		--message "$(DEPLOY_MESSAGE)"

verify_live:
	@curl -fsSI -L "$(NETLIFY_SITE_URL)/" | head -n 1
	@curl -fsSI -L "$(NETLIFY_SITE_URL)/privacy" | head -n 1
	@curl -fsSI -L "$(NETLIFY_SITE_URL)/sitemap.xml" | head -n 1
	@curl -fsSI -L "$(NETLIFY_SITE_URL)/robots.txt" | head -n 1
	@curl -fsSI -L "$(NETLIFY_SITE_URL)/llms.txt" | head -n 1
	@curl -fsSI -L "$(NETLIFY_SITE_URL)/images/tastebuddy_icon.png" | head -n 1
	@curl -fsSI -L "$(NETLIFY_SITE_URL)/images/tastebuddy_preview.webp" | head -n 1
	@curl -fsSI -L "$(NETLIFY_SITE_URL)/images/og-klaiber-tastebuddy.jpg" | head -n 1

clean:
	rm -rf build .dart_tool
