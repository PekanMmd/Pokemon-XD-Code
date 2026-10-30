.PHONY: setup gen check-gen copy build build-god build-colo build-pbr clean

all: build

PYTHON ?= python3
GEN := CLI\ Compilers/GoD\ Tool\ Compiler\ Gen/generate.py

# Rewrite link.sh/link.bat/copy.sh/copy.bat from the Xcode project's target
# membership. Run this after adding, removing or re-targeting a file: `setup`
# only replays the committed scripts, so without it they drift from the project
# and the SwiftPM build links symlinks to files that aren't there any more.
# Needs the pbxproj package: pip install -r "CLI Compilers/GoD Tool Compiler Gen/requirements.txt"
gen:
	$(PYTHON) $(GEN)

# Fails when the committed scripts are not what the project would generate.
# Leaves the refreshed scripts in the working tree so the diff shows the drift.
check-gen: gen
	git diff --exit-code -- CLI\ Compilers/link.sh CLI\ Compilers/link.bat \
		CLI\ Compilers/copy.sh CLI\ Compilers/copy.bat

setup:
	./CLI\ Compilers/link.sh

copy:
	./CLI\ Compilers/copy.sh

build: setup
	swift build

build-god:
	swift build --product GoD-CLI

build-colo:
	swift build --product Colosseum-CLI

build-pbr:
	swift build --product PBR-CLI

clean:
	rm -rf .build
