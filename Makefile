CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3448-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3448 demo
grafico:
	./bin/ara3448 grafico assets/grafico.svg
serve:
	./bin/ara3448 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3448 demo
	./bin/ara3448 grafico /tmp/ara3448-grafico.svg
	diff assets/grafico.svg /tmp/ara3448-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3448-bin
clean:
	rm -f bin/ara3448-bin
