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
LILY_OBJS  := $(foreach ext,pages svg midi opus,$(addsuffix .$(ext),$(LILY_BASES)))

build/%.ly.pages build/%.ly.svg build/%.ly.midi build/%.ly.opus &: src/%.ly $(SOUNDFONT) mk/lily.mk
	$(call log,LILY,build/$*.ly)
	$(Q)$(MKDIR_P) "$(@D)"
	$(Q)$(RM) -- "build/$*.ly.svg" "build/$*.ly"-[0-9]*.svg
	$(Q)$(LILYPOND) -o "build/$*.ly" --svg "$<" $(LILY_S)
	$(Q)if [ -f "build/$*.ly-1.svg" ]; then mv -- "build/$*.ly-1.svg" "build/$*.ly.svg"; fi
	$(Q)set -o pipefail; $(FLUIDSYNTH) -q -ni -g 0.5 -T raw -O s16 -E little -r 44100 -F- \
		$(if $(SOUNDFONT),"$(SOUNDFONT)") "build/$*.ly.midi" | $(FFMPEG) -nostdin -loglevel error -y \
		-f s16le -ar 44100 -ac 2 -i pipe:0 -c:a libopus -b:a 80k "build/$*.ly.opus"
	$(Q)$(if $(filter y,$(MINIFY)),shopt -s nullglob; $(MINIFY_CMD) -a -i "build/$*.ly.svg" "build/$*.ly"-[0-9]*.svg)
	$(Q)cd "$(@D)" && shopt -s nullglob && \
		printf '%s\n' "$(notdir $*).ly.svg" "$(notdir $*).ly"-[0-9]*.svg | sort -V > "$(notdir $*).ly.pages"

$(foreach dir,$(sort $(dir $(LILY_BASES))),\
	$(eval $(dir)index.html $(dir)index.pdf: $(addsuffix .pages,$(filter $(dir)%,$(LILY_BASES)))))
