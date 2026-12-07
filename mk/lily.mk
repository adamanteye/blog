ifeq ($(V),y)
	LILYPOND := lilypond
	LILY_S :=
else
	LILYPOND := lilypond -s
	LILY_S := 2>/dev/null
endif

FLUIDSYNTH ?= fluidsynth
FFMPEG     ?= ffmpeg

LILY_SRCS  := $(shell find src/ -name '*.ly')
LILY_BASES := $(patsubst src/%,build/%,$(LILY_SRCS))
LILY_OBJS  := $(foreach ext,svg midi opus,$(addsuffix .$(ext),$(LILY_BASES)))

build/%.ly.svg build/%.ly.midi build/%.ly.opus &: src/%.ly $(SOUNDFONT) mk/lily.mk
	$(call log,LILY,build/$*.ly)
	$(Q)$(MKDIR_P) "$(@D)"
	$(Q)$(LILYPOND) -o "build/$*.ly" --svg "$<" $(LILY_S)
	$(Q)set -o pipefail; $(FLUIDSYNTH) -q -ni -g 0.5 -T raw -O s16 -E little -r 44100 -F- \
		$(if $(SOUNDFONT),"$(SOUNDFONT)") "build/$*.ly.midi" | $(FFMPEG) -nostdin -loglevel error -y \
		-f s16le -ar 44100 -ac 2 -i pipe:0 -c:a libopus -b:a 80k "build/$*.ly.opus"
	$(Q)$(if $(filter y,$(MINIFY)),$(MINIFY_CMD) -a -i "build/$*.ly.svg")

# Paginate full scores in LilyPond for the posts' Print links.
build/2026/03/01-that-beloved-star/index.pdf: src/2026/03/01-that-beloved-star/いとしあの星.ly
build/2026/12/07-where-the-dragon-rises/index.pdf: src/2026/12/07-where-the-dragon-rises/where-the-dragon-rises.ly

build/2026/03/01-that-beloved-star/index.pdf build/2026/12/07-where-the-dragon-rises/index.pdf: mk/lily.mk
	$(call log,LILY,$@)
	$(Q)$(MKDIR_P) "$(@D)"
	$(Q)$(LILYPOND) -o "$(@:.pdf=)" --pdf -dbackend=cairo -dmidi-extension=pdf.midi "$(filter %.ly,$^)" $(LILY_S)
	$(Q)$(RM) "$@.midi"
