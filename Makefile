#!/bin/make
# SPDX-License-Identifier: GPL-3.0+
# Copyright (C) 2026 Michal Rábek <rabek33@gmail.com> All rights reserved.
# Generated with the help of Google Gemini 3

MAIN:=page
DEPS:=$(wildcard image*)
DOCKER_IMAGE:='docker.io/leplusorg/latex:autobuild-debian'

$(MAIN).pdf: $(MAIN).tex $(DEPS)
	@echo $$PWD
	docker run --userns=keep-id --rm -v $$(pwd):/home/latex:U $(DOCKER_IMAGE) latexmk -pdf $<

clean:
	docker run --userns=keep-id --rm -v $$(pwd):/home/latex:U $(DOCKER_IMAGE) latexmk -C $<

.PHONY: clean

