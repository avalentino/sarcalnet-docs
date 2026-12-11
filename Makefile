#!/usr/bin/make -f

.PHONY: default html pdf clean artificial-targets latexpdf

XSLX2RST = python3 xlsx2rst.py
ATXLSX = sarcalnet_corner_reflector_submission_template_v1.7.1.xlsx
DTXLSX = sarcalnet_distributed_target_submission_template_v1.2.0.xlsx

default: artificial-targets html

artificial-targets:
	$(XSLX2RST) --generator sphinx --output docs/artificial-targets --force --title "Artificial Targets Submission Template" "$(ATXLSX)"
	$(XSLX2RST) --generator sphinx --output docs/distributed-targets --force --title "Distributed Targets Submission Template" "$(DTXLSX)"

html latexpdf clean:
	$(MAKE) -C docs $@

pdf: latexpdf
