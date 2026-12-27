CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4838-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4838 demo
grafico:
	./bin/ara4838 grafico assets/grafico.svg
serve:
	./bin/ara4838 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4838 demo
	./bin/ara4838 grafico /tmp/ara4838-grafico.svg
	diff assets/grafico.svg /tmp/ara4838-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4838-bin
clean:
	rm -f bin/ara4838-bin
