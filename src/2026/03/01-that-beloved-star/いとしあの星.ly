\version "2.24.4"

% Arrangement based on the MuScriptor transcription of the recording.
% Score durations follow the 2/4 meter. Playback keeps the source timing for the melodic lines.
% The vocal line includes the recurring stanza at measures 141–170.

\header {
  title = \markup \override #'(font-name . "Source Han Serif") "いとしあの星"
  subtitle = \markup \override #'(font-name . "Source Han Serif") "歌と小編成のための編曲"
  composer = \markup \override #'(font-name . "Source Han Serif") "服部良一"
  poet = \markup \override #'(font-name . "Source Han Serif") "サトウハチロー"
  tagline = ##f
}

#(set-global-staff-size 16)
#(ly:set-option 'point-and-click #f)

\paper {
  #(set-paper-size "a4landscape")
  left-margin = 10\mm
  right-margin = 10\mm
  top-margin = 8\mm
  bottom-margin = 8\mm
  short-indent = 12\mm
}

scoreTime = {
  \numericTimeSignature
  \time 2/4
}

pitchedScoreTime = {
  \scoreTime
  \key bes \minor
}

#(define transcribedDrumStyle
   (alist->hash-table
    '((bassdrum () #f -3)
      (snare () #f 1)
      (lowfloortom () #f -2)
      (closedhihat cross #f 5)
      (highfloortom () #f 0)
      (ridecymbala cross #f 4)
      (tambourine cross #f 2)
      (ridecymbalb cross #f 6))))

% Notated parts.
vocalLine = \fixed c' {
  % Measure 1
  R2*8 |
  % Measure 9
  R2*8 |
  % Measure 17
  R2*4 |
  bes2 |
  R2 |
  f2 |
  bes4 bes4 |
  % Measure 25
  aes8 f4. |
  f2 |
  bes,4 f4 |
  ees8 f8 des8 bes,8 |
  bes,2 |
  R2 |
  f4 f8 f8 |
  bes4 aes4 |
  % Measure 33
  bes8 bes16 c'16 bes16 c'16 bes16 aes16 |
  f16 ees16 f4. |
  ees4. ees8 |
  des4 ees4 |
  f2~ |
  f4 r4 |
  f4 ees8 des8 |
  bes,8 bes,8 r8 des8 |
  % Measure 41
  f8 aes8 aes16 f16 ees8 |
  f4 r4 |
  R2*6 |
  % Measure 49
  R2*8 |
  % Measure 57
  R2*6 |
  f2 |
  bes2 |
  % Measure 65
  aes8 f8 f4 |
  ees8 f16 aes16 bes16 aes16 f16 ees16 |
  bes,4 f4 |
  ees8 f8 ees16 des16 bes,8 |
  bes,4 r4 |
  R2 |
  f2 |
  bes4 aes4 |
  % Measure 73
  bes8 bes8 bes4 |
  f2 |
  ees4. ees8 |
  des4 ees4 |
  f2~ |
  f4 r4 |
  f4 ees8 des8 |
  bes,8 des16 bes,16 des8 des16 ees16 |
  % Measure 81
  f8 aes8 aes16 f16 ees8 |
  f8 f8 f8 r8 |
  f4 bes8 aes8 |
  bes8 des'4 aes8 |
  r8 f8 f8 ees8 |
  f4 aes4 |
  bes2~ |
  bes2 |
  % Measure 89
  bes4 bes4 |
  R2*7 |
  % Measure 97
  R2*8 |
  % Measure 105
  R2*6 |
  f2 |
  bes4 bes4 |
  % Measure 113
  aes4 f8 ees8 |
  ees16 f8 aes16 bes16 aes16 f16 ees16 |
  bes,4 f4 |
  ees8. f16 ees16 des16 bes,8 |
  bes,2 |
  c2 |
  f2 |
  bes4 aes4 |
  % Measure 121
  bes8 bes16 des'16 bes16 c'16 bes16 aes16 |
  f4. r8 |
  ees4. ees8 |
  des4 ees4 |
  aes2~ |
  aes4. r8 |
  f4 ees8 des8 |
  bes,8 bes,8 des8 ees8 |
  % Measure 129
  f8 aes8 aes16 f16 ees8 |
  f2 |
  f4 bes8 aes8 |
  bes4 des'16 bes16 aes8 |
  r8 f4 ees8 |
  f4 aes8 bes8 |
  bes2~ |
  bes4. bes8 |
  % Measure 137
  R2*4 |
  bes2~ |
  bes2 |
  f2 |
  bes4 bes4 |
  % Measure 145
  aes8 f8 f16 aes16 f16 ees16 |
  f2 |
  bes,8 bes,8 f4 |
  ees4 des4 |
  bes,2 |
  R2 |
  f2 |
  bes4 aes4 |
  % Measure 153
  bes8 bes8 bes8 bes16 aes16 |
  f4. r8 |
  ees4. ees8 |
  des4 ees8. aes16 |
  aes16 f8. f4~ |
  f4 r4 |
  f4 ees8 des8 |
  bes,8 bes,8 des8 ees8 |
  % Measure 161
  f8 f8 aes8 ees8 |
  f2 |
  f4 bes8 aes8 |
  bes8 des'8 des'8 aes8 |
  r8 f8 f8 ees8~ |
  ees8 f8 aes8 des'8 |
  bes2~ |
  bes2 |
  % Measure 169
  bes2~ |
  bes4 r4 |
  R2*6 |
  % Measure 177
  R2*4 |
}

guitar = \fixed c' {
  % Measure 1
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>16
  <bes,, f, bes, des f bes>16 |
  <bes,, f, aes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f des'>8 <bes,, f, bes, des aes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>16
  <bes,, f, bes, des f bes>16 |
  <bes,, f, aes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f des'>8 <bes,, f, bes, des aes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 9
  <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 |
  <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 17
  <bes,, f, des ees>8 <bes,, f, bes, des f>8 <bes,, f, aes, des f>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f c'>8 <bes,, f, bes, des f des'>8 <bes,, f, bes, des f bes>16 <aes, aes>16
  <bes,, f, bes, des f>8 |
  <f,, c, f, aes, c f>8 <f,, c, f, aes, c f>8 <f,, c, f, aes, c f>8 <c, f, aes, f bes>8 |
  <bes,, f, bes, d f bes>8 <bes,, f, bes, d f>8 <bes,, f, bes, d f>8 <bes,, f, bes, d f>8 |
  <bes,, f, bes, d f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 |
  % Measure 25
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des bes>8 <bes,, f, bes, f bes>8 <bes,, f, des f bes>8 |
  <bes,, f, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des bes>8 <bes,, f, bes, des bes>8
  |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  % Measure 33
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des bes>8 <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <aes,, ees, aes, c aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8
  <aes,, ees, aes, c aes>8 |
  <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c aes>8
  <aes,, ees, aes, c ees aes>8 |
  <des, aes, des aes>8 <des, aes, des f aes>8 <c, g, c e g>8 <c, g, c e g>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <a,, e, a, c e a>8 <a,, e, a, c e a>8 |
  <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, f bes>8
  |
  <bes,, f, des f bes>8 <bes,, f, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, f bes>8 |
  % Measure 41
  <des, aes, des aes>8 <des, aes, des f>8 <des, aes, des f>8 <des, aes, des f aes>8 |
  <f, c a>8 <ees, bes, c f a>8 <des, aes, c a>8 <c, g, ees f a>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des aes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des aes>8 |
  <bes,,~ f,~ bes,~ des~ aes~>2 |
  <bes,, f, bes, des aes>2 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 49
  r8 <bes,, bes,>8 r8 <bes,, bes,>8 |
  r8 f,8 r8 f,8 |
  r8 <des, des des'>8 r8 <f, f>8 |
  <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 |
  <bes, des f bes>8 <bes, des f bes>8 <des f bes ees'>8 <bes, des f bes>8 |
  <des f bes ees'>8 <bes, des f bes>8 <des f bes ees'>8 <bes, des f bes>8 |
  <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 |
  <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 |
  % Measure 57
  <bes,, bes, des f bes>8 <des, bes, des f bes>8 <ees, bes, des f bes>8 <f, bes, des f bes>8 |
  <ees, bes, des f bes>8 <des, bes, des f bes>8 <ees, bes, des f bes>16 des,16 <bes,, bes, des f bes>8 |
  <des, bes, des f bes>16 bes,,16 <aes,, des f bes>8 <f,, bes, des f>8 <f,, bes, des f>8 |
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  <bes,, bes, des>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  % Measure 65
  <bes,, bes, des f bes>8 <bes, des bes>8 <bes,, bes, des bes>8 <bes, des f bes>8 |
  <bes,, bes, des f>8 <bes, des bes>8 <bes,, bes, des f>8 <bes, des bes>8 |
  <bes,, des f bes>8 <bes, des f bes>8 <bes,, bes, des bes>8 <bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes, des bes>8 <bes,, bes, des f bes>8 <des f bes>8 |
  <bes,, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des f>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  % Measure 73
  <bes,, bes, des f>8 <bes, des f>8 <bes,, bes, des f>8 <bes, des f bes>8 |
  <bes, des bes>8 <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 |
  <aes, c aes>8 <aes, c ees aes>8 <aes, c ees aes>8 <aes, c aes>8 |
  <aes, c ees aes>8 <aes, c ees aes>8 <aes, c aes>8 <aes, c ees aes>8 |
  <des, des aes>8 <des, des f aes>8 <c, c f aes>8 <c, c f aes>8 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <a,, a, c f>8 <a,, a, c f>8 |
  <bes,, bes, des>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, f>8 |
  <bes,, des f>8 <bes,, bes, f>8 <bes,, bes, f>8 <bes,, bes, ees f>8 |
  % Measure 81
  <des, aes, des>8 <des, aes, des f>8 <des, aes, des f>8 <des, aes, des f>8 |
  <f, c a>8 <ees, a, c>8 <des, aes, des>8 <c, aes, ees f>8 |
  bes,,8 <bes, des f>8 f,,8 <bes, des f>8 |
  bes,,8 <bes, des f bes>8 f,,8 <bes, des f>8 |
  <f,~ aes~>2 |
  <f, aes>2 |
  <bes,, bes, des f c'>8 <bes,, bes, des f bes>8 <des f bes ees'>8 <bes,, bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  % Measure 89
  <bes,, bes, des f>8 <bes,, bes, des f bes>8 <bes,, bes, des f>8 <bes,, bes, des f bes>8 |
  <bes,, des ees aes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes,, des f aes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>16
  <bes,, bes, des f bes>16 |
  <bes,, aes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes,, des f aes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  % Measure 97
  <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 |
  <ees, bes, ges des'>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f c'>8 <bes,, bes, des f des'>8 <bes,, bes, des f bes>8 |
  <bes,, f, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  <ees, bes, ees ges>8 <ees, bes, ees f>8 <ees, bes, ges aes>8 <ees, bes, ees ges>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 105
  <bes,, f, des ees>8 <bes,, f, bes, des f>8 <bes,, f, aes, des f>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f c'>8 <bes,, f, bes, des f des'>8 <bes,, f, bes, des f bes>16 <aes, aes>16
  <bes,, f, bes, des f>8 |
  <f,, c, f, aes, c f>16 <f, f>16 <f,, c, f, aes, c f>16 <f, f>16 <f,, c, f, aes, c f>8
  <c, f, aes, f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 |
  % Measure 113
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des bes>8
  |
  <bes,, f, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, des f bes>8
  |
  <bes,, f, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  % Measure 121
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <aes,, ees, aes, c aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8
  <aes,, ees, aes, c aes>8 |
  <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c aes>8
  <aes,, ees, aes, c ees aes>8 |
  <des, aes, des f>8 <des, aes, des f aes>8 <c, g, c e g>8 <c, g, c e g>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>4 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, f>8 |
  <bes,, f, des f>8 <bes,, f, des f>8 <bes,, f, bes, f>8 <bes,, f, bes, des f>8 |
  % Measure 129
  <des, aes, des aes>8 <des, aes, des f>8 <des, aes, des f>8 <des, aes, des f aes>8 |
  <f, c a>8 <ees, bes, ees f>8 <des, aes, des f>8 <c, g, ees f>8 |
  <bes,, f, bes, des>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <f,~ c~ f~ aes~>2 |
  <f, c f aes>2 |
  <bes,, f, bes, des f>4 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 137
  <bes,, bes,>8 <bes,, bes,>8 <aes,, aes,>4 |
  <f,, f,>4 <f,, f, f>16 r8 <aes,, aes, aes>16 |
  <bes,, bes, bes>8 <des, des des'>8 <bes,, bes, bes>16 <aes,, aes, aes>16 <bes,, bes, bes>16
  <aes,, aes, aes>16 |
  <f,, f, f>4 <f, c f>8 <aes, c f aes>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 145
  <bes,, f, bes, des f>8 <bes,, f, bes, des>8 <bes,, f, bes, des aes>8 <bes,, f, des ees>8 |
  <bes,, f, bes, des>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f>8 |
  <bes,, f, des f>8 <bes,, f, des f>8 <bes,, f, bes, des>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, ees f>8 <bes,, f, bes, des f>8 |
  <bes,, f, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 153
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <aes,, ees, aes, c aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8
  <aes,, ees, aes, c aes>8 |
  <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c aes>8
  <aes,, ees, aes, c ees aes>8 |
  <des, aes, des f>4 c,8 <c, aes, c f>8 |
  bes,,8 <bes,, bes, des f bes>8 a,,8 <a,, a, c f a>8 |
  bes,,8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, f bes>8 |
  bes,,8 <bes,, des f bes>8 <bes,, bes, f bes>8 <bes,, bes, des f bes>8 |
  % Measure 161
  des,8 <des, aes, des aes>8 <des, aes, des f>8 <des, aes, des f aes>8 |
  <f, c a c'>8 <ees, bes, f g>8 <des, aes, des f aes>8 <c, g, c ees g>8 |
  <bes,, f, bes, des>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <f, c f aes c'>8 r4. |
  R2 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 169
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <ees, bes, ees ges>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 |
  <ees, bes, ees ges bes>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 |
  <ees, bes, ees ges>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 |
  <ees, bes, ees ges bes>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 |
  <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 |
  <f, c f aes c'>8 <f, c f aes c'>8 <f, c f aes c'>8 <f, c f aes c'>8 |
  % Measure 177
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8
  <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>4 <bes,, f, bes, des f bes>4 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 r4 |
}

bassLine = \fixed c' {
  % Measure 1
  bes,,,8 bes,,8 bes,,,8 bes,,8 |
  bes,,,8 bes,,8 bes,,,8 bes,,8 |
  bes,,,8 bes,,8 bes,,,8 bes,,8 |
  bes,,,8 bes,,8 bes,,,8 bes,,8 |
  bes,,,8 bes,,8 bes,,,8 bes,,8 |
  bes,,,8 bes,,8 bes,,,8 bes,,8 |
  bes,,,8 bes,,8 bes,,,8 bes,,8 |
  bes,,,4 bes,,,4 |
  % Measure 9
  ees,,4 ees,,4 |
  ees,,8 ees,,8 ees,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 des,,4 |
  bes,,,4 des,,4 |
  ees,,4 ees,,4 |
  bes,,,4 bes,,,8 r8 |
  % Measure 17
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  f,,8 r8 f,,4 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 bes,,,8 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  % Measure 25
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  % Measure 33
  bes,,,4 bes,,,4 |
  bes,,,8 r8 bes,,,8 r8 |
  aes,,,8 r8 ees,,8 r8 |
  aes,,,8 r8 ees,,8 r8 |
  des,,8 r8 c,,8 r8 |
  bes,,,8 r8 a,,,4 |
  bes,,,8 r8 f,,8 r8 |
  bes,,,8 bes,,8 f,,8 ees,,8 |
  % Measure 41
  des,,8 r8 des,,8 r8 |
  f,,8 ees,,8 des,,8 c,,8 |
  bes,,,4 f,,4 |
  bes,,,4 bes,,,4 |
  f,,2~ |
  f,,2 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  % Measure 49
  r8 bes,,8 r8 bes,,8 |
  r8 f,,8 r8 f,,8 |
  r8 des,,8 r8 f,,8 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  % Measure 57
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  % Measure 65
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  % Measure 73
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  aes,,,8 r8 ees,,8 r8 |
  aes,,,8 r8 ees,,8 r8 |
  des,,4 c,,4 |
  bes,,,8 bes,,8 a,,,8 a,,8 |
  bes,,,8 bes,,8 f,,8 bes,,8 |
  bes,,,8 bes,,8 f,,8 ees,8 |
  % Measure 81
  des,,8 des,8 des,,8 des,8 |
  f,,8 ees,,8 des,,8 c,,8 |
  bes,,,4 f,,4 |
  bes,,,4 bes,,,4 |
  f,,8 r4. |
  R2 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  % Measure 89
  bes,,,4 bes,,,8 aes,,16 aes,,16 |
  bes,,,8 bes,,8 bes,,,8 aes,,8 |
  bes,,,8 aes,,8 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  % Measure 97
  ees,,4 ees,,4 |
  ees,,4 ees,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 des,,4 |
  ees,,4 ees,,4 |
  bes,,,4 bes,,,4 |
  % Measure 105
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  f,,4 f,,4 |
  bes,,,4 bes,,,4 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  % Measure 113
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  % Measure 121
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  aes,,,8 r8 ees,,8 r8 |
  aes,,,8 r8 ees,,8 r8 |
  des,,4 c,,4 |
  bes,,,4. bes,,,8 |
  bes,,,8 bes,,,8 bes,,,8 bes,,,8 |
  bes,,,8 bes,,,8 bes,,,8 bes,,,8 |
  % Measure 129
  des,,8 des,,8 des,,8 des,,8 |
  f,,8 ees,,8 des,,8 c,,8 |
  bes,,,8 bes,,8 f,,8 bes,,8 |
  bes,,,8 bes,,8 bes,,,8 bes,,8 |
  f,,8 r4. |
  R2 |
  bes,,,4 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  % Measure 137
  bes,,8 bes,,8 aes,,4 |
  f,,4 ees,,8 f,,16 aes,,16 |
  bes,,8 des,8 bes,,16 aes,,16 bes,,16 aes,,16 |
  f,,4 r4 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  % Measure 145
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  % Measure 153
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  aes,,,8 r8 ees,,8 r8 |
  aes,,,8 r8 ees,,8 r8 |
  des,,4 c,,4 |
  bes,,,4 a,,,4 |
  bes,,,4 f,,4 |
  bes,,,8 bes,,8 f,,8 ees,,8 |
  % Measure 161
  des,,4 des,,8 des,,8 |
  f,,8 ees,,8 des,,8 c,,8 |
  bes,,,8 bes,,,8 bes,,,8 bes,,,8 |
  bes,,,8 bes,,,8 bes,,,8 bes,,,8 |
  f,,8 r4. |
  R2 |
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 r8 bes,,,8 r8 |
  % Measure 169
  bes,,,8 r8 bes,,,8 r8 |
  bes,,,8 bes,,8 bes,,,8 bes,,8 |
  ees,,8 r8 ees,,8 r8 |
  ees,,8 r8 ees,,8 r8 |
  ees,,8 r8 ees,,8 r8 |
  ees,,8 r8 ees,,8 r8 |
  ees,,8 r8 ees,,8 r8 |
  f,,4 f,,4 |
  % Measure 177
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,4 bes,,,4 |
  bes,,,8 bes,,,8 r4 |
}

strings = \fixed c' {
  % Measure 1
  <bes bes'>4 <bes bes'>8. <bes bes'>16 |
  <bes, aes aes'>8 <bes bes'>4. |
  <des' des''>16 <bes bes'>16 <f aes aes'>8 <f f'>8 <f f'>8 |
  <f f'>2 |
  <bes bes'>4 <bes bes'>8. <bes bes'>16 |
  <bes, aes aes'>8 <bes bes'>4. |
  <des' des''>16 <bes bes'>16 <f aes aes'>8 <f f'>8 <f f'>8 |
  <f f'>2 |
  % Measure 9
  <ees, ees ees'>4 <ees, ees ees'>8. <ees, ees ees'>16 |
  <des, des des'>8 <ees, ees ees'>4. |
  <bes,,~ f f'>16 <bes,,~ ees ees'>16 <bes,,~ des des'>8 <bes,,~ bes, bes>8 <bes,,~ bes, bes>8 |
  <bes,, bes, bes>2 |
  <bes,, bes,>8 <c, c>8 <des, des>8 <bes,, bes,>8 |
  <f, f>2 |
  <ees, ges,~ ees>8 <f, ges,~ f>8 <ges,~ aes, aes>16 <f, ges,~ f>16 <ees, ges, ees>8 |
  <f, f>2 |
  % Measure 17
  <ees, bes, ees f>8 <f, f>8 <aes, bes, aes>8 <bes, bes>8 |
  <c c'>8 <des des'>8 <bes, bes>16 <aes, aes>16 <f, f>8 |
  <aes aes'>16 <f f'>16 <aes aes'>16 <f f'>16 <aes aes'>8 <bes bes'>8 |
  <bes bes'>2 |
  bes'2 |
  <bes~ bes'~>2 |
  <bes bes'>2 |
  R2 |
  % Measure 25
  R2*4 |
  bes''2 |
  c''2 |
  R2*2 |
  % Measure 33
  R2*4 |
  f'16 <ees ees'>16 <f f'>16 <aes aes'>16 <bes bes'>16 <c' c''>16 <bes bes'>16 <aes aes'>16 |
  <f f'>16 <aes aes'>16 <f f'>16 <ees ees'>16 <f f'>4 |
  <bes, bes>2 |
  bes8 bes8 <des des'>8 <ees ees'>8 |
  % Measure 41
  f'2 |
  r4 <des f>8 c8 |
  r4. f8 |
  r4. f8 |
  f8 f8 f8 ees8 |
  f4 aes8 bes8 |
  R2*2 |
  % Measure 49
  bes'16 des''16 bes'8. aes'16 bes'8 |
  f'16 aes'16 f'16 aes'16 f'16 ees'16 f'8 |
  des'16 ees'16 r16 ees'16 f'8 f'8 |
  <bes, bes>2 |
  <bes,~ bes~>8 <bes, bes~ des'>8 <bes, bes~>8 <bes f'>8 |
  <bes,~ bes~>8 <bes, bes~ des'>8 <bes,~ bes~>16 <bes, bes~ des'>16 bes8 |
  <bes,~ bes des'>16 <bes,~ bes>16 <bes,~ aes>8 bes,4 |
  <bes, bes>8 <bes, bes>8 <bes, bes>8 <bes, bes>8 |
  % Measure 57
  <bes, bes>8 <des des'>8 <ees ees'>8 <f f'>8 |
  <ees ees'>8 <des des'>8 <ees ees'>16 <des des'>16 <bes, bes>8 |
  <des des'>16 <bes, bes>16 <aes, bes, aes>8 <f, f bes>8 <f, f bes>8 |
  <bes, bes>2 |
  <bes,,~ bes,~ des~ f~ bes~ bes''~>2 |
  <bes,, bes, des f bes bes''>2 |
  R2*2 |
  % Measure 65
  R2 |
  f8 r4. |
  R2*2 |
  bes''4 bes'8 f'8 |
  c''8 bes'8 c''4 |
  R2*2 |
  % Measure 73
  R2*2 |
  ees'2 |
  aes'2 |
  f'16 ees'16 f'16 aes'16 bes'16 c''16 bes'16 aes'16 |
  f'16 aes'16 f'16 ees'16 <ees~ f'>16 <ees ees'>16 <ees~ des'>16 <ees c'>16 |
  bes2~ |
  bes4 des'8 ees'8 |
  % Measure 81
  f'2 |
  r4. c8 |
  R2*3 |
  r4. des'8 |
  r16 aes16 r8 r8. aes16 |
  R2 |
  % Measure 89
  R2 |
  r8 bes'8 bes'4 |
  des''16 bes'16 r8 f'8 f'8 |
  f'2 |
  bes'4 bes'8. bes'16 |
  aes'8 bes'8 bes'4 |
  des''16 bes'16 r8 f'8 f'8 |
  f'2 |
  % Measure 97
  ees'4 ees'8. ees'16 |
  <ees bes>8 ees'4. |
  f'16 ees'16 des'8 r4 |
  R2 |
  r8 c8 r4 |
  R2 |
  r8 ges8 ees16~ <ees f>16 r8 |
  R2 |
  % Measure 105
  <bes, f>8 r8 <bes, aes>8 r8 |
  c8 r4. |
  aes16 r16 aes16 r16 aes8 r8 |
  R2 |
  <bes'~ c''~>2 |
  <bes' c''>2 |
  R2*2 |
  % Measure 113
  R2*4 |
  bes'2~ |
  bes'2 |
  R2*2 |
  % Measure 121
  R2*2 |
  r8 ees'4. |
  aes'2 |
  f'16 ees'16 f'16 aes'16 bes'16 c''16 bes'16 aes'16 |
  f'16 aes'16 f'16 ees'8 des'16 c'16 bes16 |
  bes2 |
  bes8 bes8 des'8 ees'8 |
  % Measure 129
  f'2 |
  f'2 |
  f'4~ <f'~ bes'>8 <f'~ aes'>8 |
  <f' bes'>2 |
  f8 r4. |
  r4. des'8 |
  r16 aes8. ees'16 des'16 bes16 aes16 |
  bes8 bes4. |
  % Measure 137
  bes'8 bes'8 aes'4 |
  f'4 f16 ees16 f16 aes16 |
  bes8 des'8 bes16 aes16 bes16 aes16 |
  f4 f8 aes8 |
  R2*4 |
  % Measure 145
  R2 |
  r16 ees16 r16 aes16 r16 aes16 r16 ees16 |
  R2*2 |
  bes'2 |
  c''2 |
  R2*2 |
  % Measure 153
  R2*5 |
  r4. ees8 |
  R2*2 |
  % Measure 161
  R2*8 |
  % Measure 169
  r16 aes'16 r4. |
  r4 <bes, des bes>8 <bes, des bes>8 |
  <ees,~ ees~ ges~ ees'>16 <ees, ees ges des'>16 <ees ges>8 <ees, ees ges>8 <ees ges>8 |
  <ees, ees ges>8 <ees, ees ges>8 <ees, ees ges>8 <ees, ees ges>8 |
  <ees,~ ees~ ges~ ees'>16 <ees, ees ges des'>16 <ees ges>8 <ees, ees ges>8 <ees ges>8 |
  <ees, ees ges>8 <ees, ees ges>8 <ees, ees ges>8 <ees, ees ges>8 |
  aes'8 <bes bes'>8 <des' des''>8 <bes bes'>8 |
  <f, c aes c' aes'~>4 <f, c aes c' aes'>4 |
  % Measure 177
  <bes,,~ des~ bes~ des'~ bes'~>2 |
  <bes,, des bes des' bes'>2 |
  <bes,, des bes des' bes'>4 <bes,, des bes des' bes'>4 |
  <bes,, des bes des' bes'>8 <bes,, des bes des' bes'>8 r4 |
}

drumPart = \drummode {
  % Measure 1
  R2*2 |
  r4 <bd tomfl tamb>16 r16 tomfl16 r16 |
  <bd tomfl tamb>16 r16 tomfl16 r16 <bd tomfl tamb>16 r16 tomfl16 r16 |
  <bd tomfl tamb>16 r16 tomfl16 r16 <bd tomfl tamb>16 r16 tomfl16 r16 |
  <bd tomfl tamb>16 r16 tomfl16 r16 <bd tomfl tamb>16 r16 tomfl16 r16 |
  <bd tomfl tamb>16 r16 tomfl16 r16 <bd tomfl tamb>16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  % Measure 9
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  % Measure 17
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  bd16 r16 hhc16 r16 bd16 r16 hhc16 r16 |
  bd16 r16 hhc16 r16 bd16 r16 hhc16 r16 |
  % Measure 25
  bd16 r16 hhc16 r4 r16 |
  R2*8 |
  r8 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 cymra16 r16 |
  cymra16 r16 cymra16 r16 cymra16 r16 cymra16 r16 |
  cymra16 r16 cymra16 r16 cymra16 r16 cymra16 r16 |
  % Measure 41
  cymra16 r16 cymra16 r16 cymra16 r16 cymra16 r16 |
  cymra16 r16 cymra16 r16 cymra16 r16 cymra16 r16 |
  R2*13 |
  r4 <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 |
  % Measure 57
  <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 |
  <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 |
  <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 |
  <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 <tomfl tomfh>16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  bd16 r16 sn16 r8. sn16 r16 |
  r8 sn16 r8. sn16 r16 |
  % Measure 65
  R2*13 |
  r8 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  % Measure 81
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 cymra16 r16 |
  cymra16 r16 cymra16 r16 cymra16 r16 cymra16 r16 |
  cymra16 r16 cymra16 r16 cymra16 r16 cymra16 r16 |
  cymra16 r4. r16 |
  R2*5 |
  r4 bd16 r16 bd16 r16 |
  bd16 r16 bd16 r16 bd16 r16 bd16 r16 |
  bd16 r16 bd16 r16 bd16 r16 bd16 r16 |
  bd16 r16 bd16 r16 bd16 r16 bd16 r16 |
  bd16 r16 bd16 r16 bd16 r8. |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  % Measure 97
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 <bd tomfl>16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 tomfl16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 bd16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 tomfl16 r16 tomfl16 r16 |
  <bd tomfl>16 r16 tomfl16 r16 <bd tomfl>16 r16 tomfl16 r16 |
  % Measure 105
  tomfl16 r16 tomfl16 r16 tomfl16 r16 tomfl16 r16 |
  tomfl16 r16 tomfl16 r16 tomfl16 r16 tomfl16 r16 |
  tomfl16 r16 tomfl16 r16 tomfl16 r16 tomfl16 r16 |
  tomfl16 r16 tomfl16 r16 tomfl16 r16 tomfl16 r16 |
  <bd sn tomfh>16 r16 <bd sn tomfh>16 r16 <bd sn tomfh>16 r16 <bd sn tomfh>16 r16 |
  <bd sn tomfh>16 r16 <bd sn tomfh>16 r16 <bd sn tomfh>16 r16 <bd sn tomfh>16 r16 |
  <bd hhc>16 r16 <sn hhc>16 r16 <bd hhc>16 r16 <sn hhc>16 r16 |
  <bd hhc>16 r16 <sn hhc>16 r16 <bd hhc>16 r16 <sn hhc>16 r16 |
  % Measure 113
  <bd hhc>16 r16 <sn hhc>16 r4 r16 |
  R2*3 |
  r4. sn16 r16 |
  bd16 r16 sn16 r16 bd16 r16 sn16 r16 |
  bd16 r16 sn16 r16 bd16 r16 sn16 r16 |
  bd16 r16 sn16 r16 bd16 r16 sn16 r16 |
  % Measure 121
  bd16 r16 sn16 r16 bd16 r16 sn16 r16 |
  bd16 r16 sn16 r16 bd16 r16 sn16 r16 |
  bd16 r16 sn16 r16 bd16 r16 sn16 r16 |
  bd16 r16 sn16 r16 bd16 r16 sn16 r16 |
  bd16 r16 sn16 r16 bd16 r16 sn16 r16 |
  bd16 r16 sn16 r8. hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  % Measure 129
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  R2*4 |
  r4. sn16 r16 |
  r8 sn16 r8. sn16 r16 |
  % Measure 137
  sn16 r8. sn16 r8. |
  sn16 r4. r16 |
  R2*5 |
  r8 <sn hhc>16 r16 hhc16 r16 <sn hhc>16 r16 |
  % Measure 145
  hhc16 r16 <sn hhc>16 r16 hhc16 r16 <sn hhc>16 r16 |
  hhc16 r16 <sn hhc>16 r16 hhc16 r16 <sn hhc>16 r16 |
  hhc16 r16 <sn hhc>16 r16 hhc16 r16 <sn hhc>16 r16 |
  hhc16 r16 <sn hhc>16 r8. sn16 r16 |
  r8 sn16 r8. sn16 r16 |
  r8 sn16 r8. sn16 r16 |
  r8 sn16 r8. sn16 r16 |
  r8 sn16 r8. sn16 r16 |
  % Measure 153
  r8 sn16 r8. sn16 r16 |
  r8 sn16 r8. sn16 r16 |
  r8 sn16 r8. sn16 r16 |
  r8 sn16 r8. sn16 r16 |
  R2*4 |
  % Measure 161
  r4. hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r16 hhc16 r16 hhc16 r16 hhc16 r16 |
  hhc16 r4. r16 |
  R2*9 |
  <bd tomfl tamb>16 r16 tomfl16 r16 <tomfl tamb>16 r16 tomfl16 r16 |
  <tomfl tamb>16 r16 tomfl16 r16 <tomfl tamb>16 r16 tomfl16 r16 |
  % Measure 177
  <bd tomfl tamb>16 r16 <bd tomfl>16 r16 <bd tomfl tamb>16 r16 <bd tomfl>16 r16 |
  <bd tomfl tamb>16 r16 <bd tomfl>16 r16 <bd tomfl tamb>16 r16 <bd tomfl>16 r16 |
  <bd tamb cymrb>16 r8. tamb16 r8. |
  tamb16 r16 tamb16 r4 r16 |
}

% Playback parts.
vocalLinePlayback = \fixed c' {
  s1*19127/1920 bes1*319/640 s1*479/960 f1*161/320 bes1*47/192 bes1*479/1920 aes1*61/480 f1*697/1920
  f1*949/1920 bes,1*479/1920 f1*479/1920 ees1*81/640 f1*59/480 des1*81/640 bes,1*47/384 bes,1*479/960
  s1*479/960 f1*239/960 f1*61/480 f1*47/384 bes1*479/1920 aes1*479/1920 bes1*47/384 bes1*59/960
  c'1*21/320 bes1*39/640 c'1*59/960 bes1*39/640 aes1*21/320 f1*59/960 ees1*109/1920 f1*731/1920
  ees1*361/960 ees1*59/480 des1*239/960 ees1*479/1920 f1*479/640 s1*47/192 f1*479/1920 ees1*81/640
  des1*59/480 bes,1*81/640 bes,1*61/480 s1*47/384 des1*61/480 f1*81/640 aes1*47/384 aes1*59/960
  f1*21/320 ees1*47/384 f1*479/1920 s1*19597/1920 f1*949/1920 bes1*479/960 aes1*47/384 f1*61/480
  f1*479/1920 ees1*47/384 f1*39/640 aes1*59/960 bes1*21/320 aes1*59/960 f1*39/640 ees1*59/960
  bes,1*479/1920 f1*239/960 ees1*59/480 f1*81/640 ees1*59/960 des1*39/640 bes,1*61/480 bes,1*227/960
  s1*359/480 f1*479/960 bes1*239/960 aes1*479/1920 bes1*61/480 bes1*47/384 bes1*47/192 f1*161/320
  ees1*241/640 ees1*81/640 des1*479/1920 ees1*479/1920 f1*119/160 s1*47/192 f1*61/240 ees1*47/384
  des1*81/640 bes,1*61/480 des1*59/960 bes,1*39/640 des1*61/480 des1*39/640 ees1*21/320 f1*59/480
  aes1*47/384 aes1*39/640 f1*59/960 ees1*47/384 f1*61/480 f1*47/384 f1*61/480 s1*81/640 f1*479/1920
  bes1*47/384 aes1*61/480 bes1*47/384 des'1*479/1920 aes1*81/640 s1*59/480 f1*81/640 f1*47/384
  ees1*61/480 f1*479/1920 aes1*77/320 bes1*641/640 bes1*479/1920 bes1*479/1920 s1*1673/160 f1*479/960
  bes1*239/960 bes1*479/1920 aes1*77/320 f1*47/384 ees1*59/480 ees1*21/320 f1*47/384 aes1*39/640
  bes1*59/960 aes1*21/320 f1*59/960 ees1*39/640 bes,1*479/1920 f1*479/1920 ees1*353/1920 f1*21/320
  ees1*39/640 des1*59/960 bes,1*47/384 bes,1*949/1920 c1*479/960 f1*161/320 bes1*479/1920 aes1*487/1920
  bes1*47/384 bes1*59/960 des'1*39/640 bes1*59/960 c'1*39/640 bes1*59/960 aes1*59/960 f1*73/192
  s1*59/480 ees1*361/960 ees1*47/384 des1*479/1920 ees1*479/1920 aes1*331/384 s1*47/384 f1*479/1920
  ees1*81/640 des1*47/384 bes,1*61/480 bes,1*61/480 des1*47/384 ees1*81/640 f1*61/480 aes1*47/384
  aes1*21/320 f1*59/960 ees1*81/640 f1*479/960 f1*479/1920 bes1*81/640 aes1*59/480 bes1*239/960
  des'1*21/320 bes1*59/960 aes1*47/384 s1*61/480 f1*479/1920 ees1*81/640 f1*479/1920 aes1*61/480
  bes1*47/384 bes1*557/640 bes1*61/480 s1*637/320 bes1*383/384 f1*479/960 bes1*47/192 bes1*479/1920
  aes1*61/480 f1*47/384 f1*39/640 aes1*21/320 f1*59/960 ees1*59/960 f1*319/640 bes,1*47/384 bes,1*59/480
  f1*47/192 ees1*479/1920 des1*479/1920 bes,1*319/640 s1*949/1920 f1*479/960 bes1*487/1920 aes1*77/320
  bes1*61/480 bes1*47/384 bes1*61/480 bes1*39/640 aes1*59/960 f1*361/960 s1*47/384 ees1*119/320
  ees1*61/480 des1*479/1920 ees1*353/1920 aes1*21/320 aes1*39/640 f1*23/128 f1*487/960 s1*487/1920
  f1*157/640 ees1*47/384 des1*47/384 bes,1*47/384 bes,1*61/480 des1*47/384 ees1*47/384 f1*61/480
  f1*81/640 aes1*59/480 ees1*81/640 f1*161/320 f1*479/1920 bes1*47/384 aes1*61/480 bes1*47/384
  des'1*47/384 des'1*61/480 aes1*47/384 s1*61/480 f1*81/640 f1*61/480 ees1*89/384 f1*47/384 aes1*47/384
  des'1*61/480 bes1*383/384 bes1*731/960
}


guitarPlayback = \fixed c' {
  s1*17/1920 <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f>1*59/480
  <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f>1*59/960 <bes,, f, bes, des f bes>1*39/640
  <bes,, f, aes, des f>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f des'>1*47/384 <bes,, f, bes, des aes>1*227/1920
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*81/640
  <bes,, f, bes, des f bes>1*59/480 <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f>1*59/960 <bes,, f, bes, des f bes>1*59/960 <bes,, f, aes, des f>1*81/640
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f des'>1*47/384 <bes,, f, bes, des aes>1*59/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*61/480 <ees, bes, ees ges bes>1*61/480
  <ees, bes, ees ges bes>1*47/384 <ees, bes, ees ges bes>1*81/640 <ees, bes, ees ges bes>1*59/480
  <ees, bes, ees ges bes>1*81/640 <ees, bes, ees ges bes>1*47/384 <ees, bes, ees ges bes>1*59/480
  <ees, bes, ees ges bes>1*81/640 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*59/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*61/480 <ees, bes, ees ges bes>1*47/384
  <ees, bes, ees ges bes>1*61/480 <ees, bes, ees ges bes>1*47/384 <ees, bes, ees ges bes>1*61/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, des ees>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, aes, des f>1*47/384 <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f c'>1*59/480
  <bes,, f, bes, des f des'>1*81/640 <bes,, f, bes, des f bes>1*59/960 <aes, aes>1*39/640
  <bes,, f, bes, des f>1*61/480 <f,, c, f, aes, c f>1*47/384 <f,, c, f, aes, c f>1*47/384
  <f,, c, f, aes, c f>1*61/480 <c, f, aes, f bes>1*47/384 <bes,, f, bes, d f bes>1*61/480
  <bes,, f, bes, d f>1*47/384 <bes,, f, bes, d f>1*61/480 <bes,, f, bes, d f>1*47/384
  <bes,, f, bes, d f>1*81/640 <bes,, f, bes, des f bes>1*59/480 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*59/480 <bes,, f, bes, des f bes>1*81/640
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des bes>1*61/480
  <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des bes>1*109/960
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des bes>1*47/384
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des bes>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des bes>1*59/480
  <bes,, f, bes, f bes>1*81/640 <bes,, f, des f bes>1*47/384 <bes,, f, des f bes>1*59/480
  <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*81/640
  <bes,, f, bes, des f bes>1*59/480 <bes,, f, bes, des bes>1*81/640 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des bes>1*61/480 <bes,, f, bes, des bes>1*47/384 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des bes>1*227/1920 <bes,, f, bes, des bes>1*61/480
  <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*61/480 <aes,, ees, aes, c aes>1*47/384
  <aes,, ees, aes, c ees aes>1*61/480 <aes,, ees, aes, c ees aes>1*81/640
  <aes,, ees, aes, c aes>1*59/480 <aes,, ees, aes, c ees aes>1*81/640
  <aes,, ees, aes, c ees aes>1*47/384 <aes,, ees, aes, c aes>1*61/480
  <aes,, ees, aes, c ees aes>1*47/384 <des, aes, des aes>1*61/480 <des, aes, des f aes>1*47/384
  <c, g, c e g>1*61/480 <c, g, c e g>1*47/384 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f bes>1*61/480 <a,, e, a, c e a>1*47/384 <a,, e, a, c e a>1*47/384
  <bes,, f, bes, des bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*81/640
  <bes,, f, bes, f bes>1*59/480 <bes,, f, des f bes>1*81/640 <bes,, f, des f bes>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, f bes>1*61/480 <des, aes, des aes>1*81/640
  <des, aes, des f>1*47/384 <des, aes, des f>1*61/480 <des, aes, des f aes>1*47/384 <f, c a>1*61/480
  <ees, bes, c f a>1*47/384 <des, aes, c a>1*61/480 <c, g, ees f a>1*21/160
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des aes>1*47/384 <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des aes>1*59/480 <bes,, f, bes, des aes>1*383/384
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*59/480 <bes,, f, bes, des f>1*81/640
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480 s1*61/480 <bes,, bes,>1*47/384 s1*81/640
  <bes,, bes,>1*59/480 s1*81/640 f,1*47/384 s1*61/480 f,1*47/384 s1*47/384 <des, des des'>1*61/480
  s1*47/384 <f, f>1*47/384 <bes, des f bes>1*59/480 <bes, des f bes>1*47/384 <bes, des f bes>1*81/640
  <bes, des f bes>1*59/480 <bes, des f bes>1*47/384 <bes, des f bes>1*47/384 <des f bes ees'>1*47/384
  <bes, des f bes>1*47/384 <des f bes ees'>1*61/480 <bes, des f bes>1*47/384 <des f bes ees'>1*61/480
  <bes, des f bes>1*47/384 <bes, des f bes>1*61/480 <bes, des f bes>1*47/384 <bes, des f bes>1*81/640
  <bes, des f bes>1*61/480 <bes, des f bes>1*61/480 <bes, des f bes>1*47/384 <bes, des f bes>1*81/640
  <bes, des f bes>1*59/480 <bes,, bes, des f bes>1*81/640 <des, bes, des f bes>1*47/384
  <ees, bes, des f bes>1*61/480 <f, bes, des f bes>1*47/384 <ees, bes, des f bes>1*61/480
  <des, bes, des f bes>1*47/384 <ees, bes, des f bes>1*59/960 des,1*21/320
  <bes,, bes, des f bes>1*47/384 <des, bes, des f bes>1*39/640 bes,,1*21/320 <aes,, des f bes>1*59/480
  <f,, bes, des f>1*81/640 <f,, bes, des f>1*47/384 <bes,, bes, des f bes>1*61/480
  <bes, des f bes>1*47/384 <bes, des f bes>1*61/480 <bes,, bes, des f>1*47/384
  <bes,, bes, des f bes>1*61/480 <bes,, bes, des f>1*47/384 <bes,, bes, des f>1*47/384
  <bes,, bes, des f>1*61/480 <bes,, bes, des f>1*47/384 <bes,, bes, des f>1*81/640
  <bes,, bes, des f>1*59/480 <bes,, bes, des f>1*81/640 <bes,, bes, des>1*47/384
  <bes,, bes, des f>1*59/480 <bes,, bes, des f>1*81/640 <bes,, bes, des f>1*47/384
  <bes,, bes, des f>1*61/480 <bes,, bes, des f>1*47/384 <bes,, bes, des f>1*61/480
  <bes,, bes, des f>1*47/384 <bes,, bes, des f bes>1*47/384 <bes, des bes>1*61/480
  <bes,, bes, des bes>1*47/384 <bes, des f bes>1*61/480 <bes,, bes, des f>1*47/384
  <bes, des bes>1*47/384 <bes,, bes, des f>1*61/480 <bes, des bes>1*47/384 <bes,, des f bes>1*47/384
  <bes, des f bes>1*61/480 <bes,, bes, des bes>1*47/384 <bes, des f bes>1*81/640
  <bes,, bes, des f bes>1*59/480 <bes, des bes>1*81/640 <bes,, bes, des f bes>1*47/384
  <des f bes>1*61/480 <bes,, des f bes>1*47/384 <bes, des f bes>1*73/640 <bes,, bes, des f bes>1*81/640
  <bes, des f bes>1*47/384 <bes,, bes, des f bes>1*61/480 <bes, des f bes>1*47/384
  <bes,, bes, des f bes>1*61/480 <bes, des f bes>1*47/384 <bes,, bes, des bes>1*61/480
  <bes, des f bes>1*47/384 <bes,, bes, des f bes>1*81/640 <bes, des f bes>1*59/480
  <bes,, bes, des f>1*81/640 <bes, des f bes>1*47/384 <bes,, bes, des f bes>1*61/480
  <bes, des f bes>1*47/384 <bes,, bes, des f>1*61/480 <bes, des f>1*47/384 <bes,, bes, des f>1*61/480
  <bes, des f bes>1*113/960 <bes, des bes>1*61/480 <bes, des f bes>1*61/480 <bes, des f bes>1*47/384
  <bes, des f bes>1*81/640 <aes, c aes>1*61/480 <aes, c ees aes>1*47/384 <aes, c ees aes>1*61/480
  <aes, c aes>1*81/640 <aes, c ees aes>1*59/480 <aes, c ees aes>1*81/640 <aes, c aes>1*61/480
  <aes, c ees aes>1*47/384 <des, des aes>1*47/384 <des, des f aes>1*47/384 <c, c f aes>1*59/480
  <c, c f aes>1*47/384 <bes,, bes, des f>1*81/640 <bes,, bes, des f>1*61/480 <a,, a, c f>1*47/384
  <a,, a, c f>1*47/384 <bes,, bes, des>1*61/480 <bes,, bes, des f>1*61/480 <bes,, bes, des f>1*47/384
  <bes,, bes, f>1*81/640 <bes,, des f>1*61/480 <bes,, bes, f>1*47/384 <bes,, bes, f>1*61/480
  <bes,, bes, ees f>1*81/640 <des, aes, des>1*59/480 <des, aes, des f>1*47/384 <des, aes, des f>1*47/384
  <des, aes, des f>1*47/384 <f, c a>1*61/480 <ees, a, c>1*47/384 <des, aes, des>1*61/480
  <c, aes, ees f>1*81/640 bes,,1*47/384 <bes, des f>1*61/480 f,,1*47/384 <bes, des f>1*61/480
  bes,,1*47/384 <bes, des f bes>1*61/480 f,,1*47/384 <bes, des f>1*81/640 <f, aes>1*633/640
  <bes,, bes, des f c'>1*81/640 <bes,, bes, des f bes>1*59/480 <des f bes ees'>1*81/640
  <bes,, bes, des f bes>1*47/384 <bes,, bes, des f bes>1*61/480 <bes,, bes, des f bes>1*61/480
  <bes,, bes, des f bes>1*47/384 <bes,, bes, des f bes>1*81/640 <bes,, bes, des f>1*59/480
  <bes,, bes, des f bes>1*81/640 <bes,, bes, des f>1*47/384 <bes,, bes, des f bes>1*61/480
  <bes,, des ees aes>1*47/384 <bes,, bes, des f bes>1*61/480 <bes,, bes, des f bes>1*47/384
  <bes,, bes, des f bes>1*61/480 <bes,, bes, des f bes>1*47/384 <bes,, des f aes>1*21/160
  <bes,, bes, des f bes>1*81/640 <bes,, bes, des f bes>1*59/480 <bes,, bes, des f bes>1*81/640
  <bes,, bes, des f bes>1*47/384 <bes,, bes, des f bes>1*59/480 <bes,, bes, des f bes>1*81/640
  <bes,, bes, des f bes>1*47/384 <bes,, bes, des f bes>1*61/480 <bes,, bes, des f bes>1*47/384
  <bes,, bes, des f bes>1*59/960 <bes,, bes, des f bes>1*21/320 <bes,, aes, des f bes>1*47/384
  <bes,, bes, des f bes>1*47/384 <bes,, bes, des f bes>1*61/480 <bes,, bes, des f bes>1*47/384
  <bes,, bes, des f bes>1*61/480 <bes,, des f aes>1*47/384 <bes,, bes, des f bes>1*47/384
  <bes,, bes, des f bes>1*61/480 <bes,, bes, des f bes>1*81/640 <bes,, bes, des f bes>1*47/384
  <bes,, bes, des f bes>1*59/480 <bes,, bes, des f bes>1*81/640 <ees, bes, ees ges bes>1*47/384
  <ees, bes, ees ges bes>1*61/480 <ees, bes, ees ges bes>1*47/384 <ees, bes, ees ges bes>1*61/480
  <ees, bes, ges des'>1*47/384 <ees, bes, ees ges bes>1*47/384 <ees, bes, ees ges bes>1*61/480
  <ees, bes, ees ges bes>1*47/384 <bes,, bes, des f bes>1*61/480 <bes,, bes, des f bes>1*47/384
  <bes,, bes, des f bes>1*81/640 <bes,, bes, des f bes>1*59/480 <bes,, bes, des f bes>1*81/640
  <bes,, bes, des f>1*47/384 <bes,, bes, des f>1*61/480 <bes,, bes, des f>1*47/384
  <bes,, bes, des f bes>1*47/384 <bes,, bes, des f c'>1*61/480 <bes,, bes, des f des'>1*47/384
  <bes,, bes, des f bes>1*47/384 <bes,, f, bes, des f>1*59/480 <bes,, bes, des f>1*47/384
  <bes,, bes, des f>1*81/640 <bes,, bes, des f>1*59/480 <ees, bes, ees ges>1*47/384
  <ees, bes, ees f>1*81/640 <ees, bes, ges aes>1*59/480 <ees, bes, ees ges>1*81/640
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*59/480 <bes,, f, bes, des f>1*21/160
  <bes,, f, bes, des f>1*81/640 <bes,, f, des ees>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, aes, des f>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f c'>1*81/640
  <bes,, f, bes, des f des'>1*59/480 <bes,, f, bes, des f bes>1*39/640 <aes, aes>1*21/320
  <bes,, f, bes, des f>1*47/384 <f,, c, f, aes, c f>1*59/960 <f, f>1*59/960 <f,, c, f, aes, c f>1*21/320
  <f, f>1*39/640 <f,, c, f, aes, c f>1*47/384 <c, f, aes, f bes>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f bes>1*81/640
  <bes,, f, bes, des f>1*59/480 <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f bes>1*227/1920 <bes,, f, bes, des bes>1*47/384 <bes,, f, bes, des f bes>1*59/480
  <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des bes>1*47/384 <bes,, f, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des bes>1*47/384 <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, des f bes>1*47/384
  <bes,, f, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*227/1920
  <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des bes>1*81/640
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f bes>1*59/480 <bes,, f, bes, des f bes>1*81/640
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*59/480 <bes,, f, bes, des bes>1*81/640
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*59/480
  <aes,, ees, aes, c aes>1*81/640 <aes,, ees, aes, c ees aes>1*47/384
  <aes,, ees, aes, c ees aes>1*61/480 <aes,, ees, aes, c aes>1*47/384
  <aes,, ees, aes, c ees aes>1*61/480 <aes,, ees, aes, c ees aes>1*47/384
  <aes,, ees, aes, c aes>1*61/480 <aes,, ees, aes, c ees aes>1*47/384 <des, aes, des f>1*81/640
  <des, aes, des f aes>1*59/480 <c, g, c e g>1*47/384 <c, g, c e g>1*81/640
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*227/960 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des>1*81/640 <bes,, f, bes, des f>1*59/480 <bes,, f, bes, des f>1*81/640
  <bes,, f, bes, f>1*47/384 <bes,, f, des f>1*61/480 <bes,, f, des f>1*61/480 <bes,, f, bes, f>1*47/384
  <bes,, f, bes, des f>1*81/640 <des, aes, des aes>1*61/480 <des, aes, des f>1*47/384
  <des, aes, des f>1*61/480 <des, aes, des f aes>1*81/640 <f, c a>1*61/480 <ees, bes, ees f>1*47/384
  <des, aes, des f>1*61/480 <c, g, ees f>1*47/384 <bes,, f, bes, des>1*61/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*59/480
  <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f>1*47/384 <f, c f aes>1*481/480 <bes,, f, bes, des f>1*151/640
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*81/640
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*61/480
  <bes,, bes,>1*61/480 <bes,, bes,>1*47/384 <aes,, aes,>1*479/1920 <f,, f,>1*239/960 <f,, f, f>1*59/960
  s1*47/384 <aes,, aes, aes>1*59/960 <bes,, bes, bes>1*81/640 <des, des des'>1*59/480
  <bes,, bes, bes>1*39/640 <aes,, aes, aes>1*59/960 <bes,, bes, bes>1*39/640 <aes,, aes, aes>1*21/320
  <f,, f, f>1*479/1920 <f, c f>1*61/480 <aes, c f aes>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*59/480
  <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des>1*47/384 <bes,, f, bes, des aes>1*81/640
  <bes,, f, des ees>1*59/480 <bes,, f, bes, des>1*81/640 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f bes>1*59/480 <bes,, f, bes, des f>1*81/640 <bes,, f, des f>1*47/384
  <bes,, f, des f>1*59/480 <bes,, f, bes, des>1*47/384 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, ees f>1*47/384
  <bes,, f, bes, des f>1*61/480 <bes,, f, des f>1*81/640 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*59/480 <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*59/480 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*81/640
  <bes,, f, bes, des>1*59/480 <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*81/640
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*227/1920 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des>1*81/640 <bes,, f, bes, des f>1*59/480 <bes,, f, bes, des f>1*81/640
  <bes,, f, bes, des f>1*47/384 <aes,, ees, aes, c aes>1*59/480 <aes,, ees, aes, c ees aes>1*81/640
  <aes,, ees, aes, c ees aes>1*47/384 <aes,, ees, aes, c aes>1*61/480
  <aes,, ees, aes, c ees aes>1*47/384 <aes,, ees, aes, c ees aes>1*61/480
  <aes,, ees, aes, c aes>1*47/384 <aes,, ees, aes, c ees aes>1*61/480 <des, aes, des f>1*77/320
  c,1*81/640 <c, aes, c f>1*61/480 bes,,1*81/640 <bes,, bes, des f bes>1*61/480 a,,1*61/480
  <a,, a, c f a>1*81/640 bes,,1*47/384 <bes,, bes, des f bes>1*59/480 <bes,, bes, des f bes>1*47/384
  <bes,, bes, f bes>1*47/384 bes,,1*47/384 <bes,, des f bes>1*61/480 <bes,, bes, f bes>1*47/384
  <bes,, bes, des f bes>1*47/384 des,1*61/480 <des, aes, des aes>1*81/640 <des, aes, des f>1*59/480
  <des, aes, des f aes>1*81/640 <f, c a c'>1*47/384 <ees, bes, f g>1*61/480
  <des, aes, des f aes>1*61/480 <c, g, c ees g>1*81/640 <bes,, f, bes, des>1*47/384
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f>1*47/384 <f, c f aes c'>1*61/480 s1*823/960 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*59/480
  <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*47/384
  <bes,, f, bes, des f>1*61/480 <bes,, f, bes, des f>1*81/640 <bes,, f, bes, des f>1*61/480
  <bes,, f, bes, des f>1*21/160 <bes,, f, bes, des f>1*47/384 <bes,, f, bes, des f>1*61/480
  <ees, bes, ees ges>1*47/384 <ees, bes, ees ges bes>1*47/384 <ees, bes, ees ges bes>1*47/384
  <ees, bes, ees ges bes>1*47/384 <ees, bes, ees ges bes>1*61/480 <ees, bes, ees ges>1*47/384
  <ees, bes, ees ges>1*47/384 <ees, bes, ees ges>1*59/480 <ees, bes, ees ges>1*81/640
  <ees, bes, ees ges bes>1*47/384 <ees, bes, ees ges bes>1*61/480 <ees, bes, ees ges bes>1*47/384
  <ees, bes, ees ges bes>1*61/480 <ees, bes, ees ges>1*47/384 <ees, bes, ees ges>1*61/480
  <ees, bes, ees ges>1*47/384 <ees, bes, ees ges>1*81/640 <ees, bes, ees ges>1*59/480
  <ees, bes, ees ges>1*81/640 <ees, bes, ees ges>1*47/384 <f, c f aes c'>1*59/480
  <f, c f aes c'>1*81/640 <f, c f aes c'>1*47/384 <f, c f aes c'>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480
  <bes,, f, bes, des f bes>1*47/384 <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f bes>1*61/480 <bes,, f, bes, des f bes>1*47/384
  <bes,, f, bes, des f bes>1*479/1920 <bes,, f, bes, des f bes>1*487/1920
  <bes,, f, bes, des f bes>1*81/640 <bes,, f, bes, des f bes>1*61/480
}


bassLinePlayback = \fixed c' {
  s1*17/1920 bes,,,1*81/640 bes,,1*59/480 bes,,,1*81/640 bes,,1*47/384 bes,,,1*61/480 bes,,1*47/384
  bes,,,1*47/384 bes,,1*61/480 bes,,,1*47/384 bes,,1*227/1920 bes,,,1*47/384 bes,,1*61/480
  bes,,,1*47/384 bes,,1*61/480 bes,,,1*47/384 bes,,1*81/640 bes,,,1*59/480 bes,,1*81/640 bes,,,1*47/384
  bes,,1*59/480 bes,,,1*81/640 bes,,1*47/384 bes,,,1*61/480 bes,,1*47/384 bes,,,1*47/384 bes,,1*59/480
  bes,,,1*47/384 bes,,1*47/384 bes,,,1*479/1920 bes,,,1*487/1920 ees,,1*479/1920 ees,,1*479/1920
  ees,,1*81/640 ees,,1*47/384 ees,,1*479/1920 bes,,,1*157/640 bes,,,1*47/192 bes,,,1*487/1920
  bes,,,1*479/1920 bes,,,1*487/1920 des,,1*479/1920 bes,,,1*479/1920 des,,1*487/1920 ees,,1*479/1920
  ees,,1*479/1920 bes,,,1*47/192 bes,,,1*61/480 s1*47/384 bes,,,1*47/384 s1*61/480 bes,,,1*47/384
  s1*81/640 bes,,,1*59/480 s1*81/640 bes,,,1*47/384 s1*61/480 f,,1*47/384 s1*47/384 f,,1*479/1920
  bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*81/640 bes,,,1*59/480 bes,,,1*239/960
  bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*487/1920 bes,,,1*479/1920 bes,,,1*47/192 bes,,,1*479/1920
  bes,,,1*77/320 bes,,,1*479/1920 bes,,,1*47/192 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*239/960 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*239/960 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*239/960
  bes,,,1*227/1920 s1*61/480 bes,,,1*81/640 s1*61/480 aes,,,1*47/384 s1*61/480 ees,,1*81/640 s1*59/480
  aes,,,1*81/640 s1*47/384 ees,,1*61/480 s1*47/384 des,,1*61/480 s1*47/384 c,,1*61/480 s1*47/384
  bes,,,1*47/384 s1*61/480 a,,,1*47/192 bes,,,1*61/480 s1*47/384 f,,1*81/640 s1*59/480 bes,,,1*81/640
  bes,,1*61/480 f,,1*47/384 ees,,1*61/480 des,,1*81/640 s1*47/384 des,,1*61/480 s1*47/384 f,,1*61/480
  ees,,1*47/384 des,,1*61/480 c,,1*21/160 bes,,,1*47/192 f,,1*47/192 bes,,,1*479/1920 bes,,,1*157/640
  f,,1*383/384 bes,,,1*479/1920 bes,,,1*239/960 bes,,,1*479/1920 bes,,,1*479/1920 s1*61/480
  bes,,1*47/384 s1*81/640 bes,,1*59/480 s1*81/640 f,,1*47/384 s1*61/480 f,,1*47/384 s1*47/384
  des,,1*61/480 s1*47/384 f,,1*47/384 bes,,,1*157/640 bes,,,1*479/1920 bes,,,1*47/192 bes,,,1*47/192
  bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*487/1920 bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*239/960 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*239/960
  bes,,,1*479/1920 bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*47/384 s1*61/480
  bes,,,1*47/384 s1*81/640 bes,,,1*59/480 s1*81/640 bes,,,1*47/384 s1*59/480 bes,,,1*81/640 s1*47/384
  bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*61/480
  bes,,,1*47/384 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*81/640
  bes,,,1*59/480 s1*81/640 bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*73/640 bes,,,1*81/640 s1*47/384
  bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*81/640 s1*59/480
  bes,,,1*81/640 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*113/960
  bes,,,1*61/480 s1*61/480 bes,,,1*47/384 s1*81/640 aes,,,1*61/480 s1*47/384 ees,,1*61/480 s1*81/640
  aes,,,1*59/480 s1*81/640 ees,,1*61/480 s1*47/384 des,,1*47/192 c,,1*157/640 bes,,,1*81/640
  bes,,1*61/480 a,,,1*47/384 a,,1*47/384 bes,,,1*61/480 bes,,1*61/480 f,,1*47/384 bes,,1*81/640
  bes,,,1*61/480 bes,,1*47/384 f,,1*61/480 ees,1*81/640 des,,1*59/480 des,1*47/384 des,,1*47/384
  des,1*47/384 f,,1*61/480 ees,,1*47/384 des,,1*61/480 c,,1*81/640 bes,,,1*479/1920 f,,1*479/1920
  bes,,,1*479/1920 bes,,,1*239/960 f,,1*59/480 s1*1663/1920 bes,,,1*81/640 s1*59/480 bes,,,1*81/640
  s1*47/384 bes,,,1*61/480 s1*61/480 bes,,,1*47/384 s1*81/640 bes,,,1*479/1920 bes,,,1*47/384
  aes,,1*21/320 aes,,1*59/960 bes,,,1*47/384 bes,,1*61/480 bes,,,1*47/384 aes,,1*61/480 bes,,,1*47/384
  aes,,1*21/160 bes,,,1*479/1920 bes,,,1*239/960 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*47/192 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*239/960 bes,,,1*479/1920
  ees,,1*479/1920 ees,,1*479/1920 ees,,1*47/192 ees,,1*479/1920 bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*239/960 bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*47/192 bes,,,1*157/640 des,,1*479/1920
  ees,,1*239/960 ees,,1*479/1920 bes,,,1*157/640 bes,,,1*33/128 bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*239/960 f,,1*479/1920 f,,1*479/1920 bes,,,1*479/1920 bes,,,1*47/192
  bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*47/384
  bes,,,1*61/480 s1*47/384 bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*81/640 bes,,,1*59/480 s1*81/640
  bes,,,1*47/384 s1*227/1920 bes,,,1*47/384 s1*59/480 bes,,,1*81/640 s1*47/384 bes,,,1*61/480 s1*47/384
  bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*47/384
  bes,,,1*61/480 s1*47/384 bes,,,1*227/1920 s1*81/640 bes,,,1*47/384 s1*61/480 bes,,,1*61/480 s1*47/384
  bes,,,1*81/640 s1*61/480 bes,,,1*47/384 s1*61/480 bes,,,1*81/640 s1*59/480 bes,,,1*81/640 s1*61/480
  bes,,,1*47/384 s1*47/384 bes,,,1*47/384 s1*59/480 bes,,,1*81/640 s1*61/480 bes,,,1*81/640 s1*59/480
  aes,,,1*81/640 s1*47/384 ees,,1*61/480 s1*47/384 aes,,,1*61/480 s1*47/384 ees,,1*61/480 s1*47/384
  des,,1*479/1920 c,,1*239/960 bes,,,1*349/960 bes,,,1*47/384 bes,,,1*81/640 bes,,,1*59/480
  bes,,,1*81/640 bes,,,1*47/384 bes,,,1*61/480 bes,,,1*61/480 bes,,,1*47/384 bes,,,1*81/640
  des,,1*61/480 des,,1*47/384 des,,1*61/480 des,,1*81/640 f,,1*61/480 ees,,1*47/384 des,,1*61/480
  c,,1*47/384 bes,,,1*61/480 bes,,1*47/384 f,,1*81/640 bes,,1*59/480 bes,,,1*81/640 bes,,1*47/384
  bes,,,1*61/480 bes,,1*47/384 f,,1*61/480 s1*7/8 bes,,,1*151/640 bes,,,1*61/480 s1*61/480
  bes,,,1*81/640 s1*61/480 bes,,,1*81/640 s1*61/480 bes,,1*61/480 bes,,1*47/384 aes,,1*479/1920
  f,,1*239/960 ees,,1*59/480 f,,1*39/640 aes,,1*59/960 bes,,1*81/640 des,1*59/480 bes,,1*39/640
  aes,,1*59/960 bes,,1*39/640 aes,,1*21/320 f,,1*479/1920 s1*479/1920 bes,,,1*61/480 s1*47/384
  bes,,,1*81/640 s1*59/480 bes,,,1*81/640 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*47/384 s1*61/480
  bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*47/384 bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*47/384
  bes,,,1*81/640 s1*59/480 bes,,,1*81/640 s1*47/384 bes,,,1*59/480 s1*81/640 bes,,,1*47/384 s1*59/480
  bes,,,1*47/384 s1*47/384 bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*61/480 bes,,,1*81/640 s1*47/384
  bes,,,1*59/480 s1*81/640 bes,,,1*47/384 s1*59/480 bes,,,1*47/384 s1*81/640 bes,,,1*59/480 s1*81/640
  bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*81/640 bes,,,1*47/384 s1*227/1920 bes,,,1*61/480 s1*47/384
  bes,,,1*61/480 s1*47/384 bes,,,1*81/640 s1*59/480 bes,,,1*81/640 s1*47/384 aes,,,1*59/480 s1*81/640
  ees,,1*47/384 s1*61/480 aes,,,1*47/384 s1*61/480 ees,,1*47/384 s1*61/480 des,,1*77/320 c,,1*487/1920
  bes,,,1*487/1920 a,,,1*487/1920 bes,,,1*157/640 f,,1*47/192 bes,,,1*47/384 bes,,1*61/480 f,,1*47/384
  ees,,1*47/384 des,,1*487/1920 des,,1*59/480 des,,1*81/640 f,,1*47/384 ees,,1*61/480 des,,1*61/480
  c,,1*81/640 bes,,,1*47/384 bes,,,1*61/480 bes,,,1*47/384 bes,,,1*61/480 bes,,,1*47/384 bes,,,1*47/384
  bes,,,1*61/480 bes,,,1*47/384 f,,1*61/480 s1*823/960 bes,,,1*47/384 s1*61/480 bes,,,1*47/384 s1*61/480
  bes,,,1*47/384 s1*81/640 bes,,,1*59/480 s1*81/640 bes,,,1*61/480 s1*47/384 bes,,,1*61/480 s1*81/640
  bes,,,1*61/480 bes,,1*21/160 bes,,,1*47/384 bes,,1*61/480 ees,,1*47/384 s1*47/384 ees,,1*47/384
  s1*47/384 ees,,1*61/480 s1*47/384 ees,,1*47/384 s1*59/480 ees,,1*81/640 s1*47/384 ees,,1*61/480
  s1*47/384 ees,,1*61/480 s1*47/384 ees,,1*61/480 s1*47/384 ees,,1*81/640 s1*59/480 ees,,1*81/640
  s1*47/384 f,,1*479/1920 f,,1*479/1920 bes,,,1*47/192 bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*479/1920 bes,,,1*487/1920 bes,,,1*81/640 bes,,,1*61/480
}


stringsPlaybackOne = \fixed c' {
  s1*17/1920 <bes bes'>1*479/1920 <bes bes'>1*361/1920 <bes bes'>1*39/640 <bes, aes aes'>1*61/480
  <bes bes'>1*119/320 <des' des''>1*59/960 <bes bes'>1*39/640 <f aes aes'>1*227/1920 <f f'>1*47/384
  <f f'>1*61/480 <f f'>1*319/640 <bes bes'>1*479/1920 <bes bes'>1*353/1920 <bes bes'>1*59/960
  <bes, aes aes'>1*81/640 <bes bes'>1*119/320 <des' des''>1*59/960 <bes bes'>1*39/640
  <f aes aes'>1*59/480 <f f'>1*47/384 <f f'>1*47/384 <f f'>1*161/320 <ees, ees ees'>1*479/1920
  <ees, ees ees'>1*361/1920 <ees, ees ees'>1*59/960 <des, des des'>1*81/640 <ees, ees ees'>1*119/320
  <f f'>1*59/960 <ees ees'>1*39/640 <des des'>1*59/480 <bes, bes>1*47/384 <bes, bes>1*47/384
  <bes, bes>1*161/320 <bes,, bes,>1*61/480 <c, c>1*81/640 <des, des>1*47/384 <bes,, bes,>1*61/480
  <f, f>1*161/320 <ees, ees>1*47/384 <f, f>1*61/480 <aes, aes>1*39/640 <f, f>1*59/960 <ees, ees>1*61/480
  <f, f>1*949/1920 <ees, bes, ees f>1*47/384 <f, f>1*61/480 <aes, bes, aes>1*47/384 <bes, bes>1*81/640
  <c c'>1*59/480 <des des'>1*81/640 <bes, bes>1*59/960 <aes, aes>1*39/640 <f, f>1*61/480
  <aes aes'>1*59/960 <f f'>1*39/640 <aes aes'>1*59/960 <f f'>1*39/640 <aes aes'>1*61/480
  <bes bes'>1*47/384 <bes bes'>1*479/960 bes'1*319/640 <bes bes'>1*481/480 s1*2377/960 bes''1*479/960
  c''1*479/960 s1*383/128 f'1*59/960 <ees ees'>1*21/320 <f f'>1*39/640 <aes aes'>1*59/960
  <bes bes'>1*59/960 <c' c''>1*21/320 <bes bes'>1*39/640 <aes aes'>1*59/960 <f f'>1*39/640
  <aes aes'>1*59/960 <f f'>1*21/320 <ees ees'>1*59/960 <f f'>1*47/192 <bes, bes>1*479/960 bes1*81/640
  bes1*61/480 <des des'>1*47/384 <ees ees'>1*61/480 f'1*319/640 s1*479/1920 <des f>1*61/480 c1*21/160
  s1*47/128 f1*47/384 s1*119/320 f1*59/480 f1*47/384 f1*81/640 f1*59/480 ees1*81/640 f1*479/1920
  aes1*47/384 bes1*61/480 s1*383/384 bes'1*59/960 des''1*21/320 bes'1*11/60 aes'1*21/320 bes'1*59/480
  f'1*39/640 aes'1*21/320 f'1*59/960 aes'1*39/640 f'1*59/960 ees'1*21/320 f'1*47/384 des'1*59/960
  ees'1*39/640 s1*21/320 ees'1*59/960 f'1*47/384 f'1*47/384 <bes, bes>1*95/192 bes,1*47/192 bes,1*47/384
  f'1*47/384 bes,1*479/1920 bes,1*61/480 s1*47/384 <bes des'>1*59/960 bes1*21/320 aes1*47/384
  s1*487/1920 <bes, bes>1*61/480 <bes, bes>1*47/384 <bes, bes>1*81/640 <bes, bes>1*59/480
  <bes, bes>1*81/640 <des des'>1*47/384 <ees ees'>1*61/480 <f f'>1*47/384 <ees ees'>1*61/480
  <des des'>1*47/384 <ees ees'>1*59/960 <des des'>1*21/320 <bes, bes>1*47/384 <des des'>1*39/640
  <bes, bes>1*21/320 <aes, bes, aes>1*59/480 <f, f bes>1*81/640 <f, f bes>1*47/384 <bes, bes>1*479/960
  <bes,, bes, des f bes bes''>1*383/384 s1*191/128 f1*47/384 s1*2629/1920 bes''1*227/960 bes'1*81/640
  f'1*47/384 c''1*61/480 bes'1*47/384 c''1*479/1920 s1*383/192 ees'1*161/320 aes'1*479/960 f'1*59/960
  ees'1*39/640 f'1*59/960 aes'1*39/640 bes'1*59/960 c''1*59/960 bes'1*39/640 aes'1*59/960 f'1*39/640
  aes'1*21/320 f'1*59/960 ees'1*21/320 f'1*59/960 ees'1*39/640 des'1*59/960 c'1*39/640 bes1*289/384
  des'1*61/480 ees'1*81/640 f'1*941/1920 s1*241/640 c1*81/640 s1*719/384 des'1*73/640 s1*39/640
  aes1*21/320 s1*199/640 aes1*39/640 s1*2159/1920 bes'1*61/480 bes'1*479/1920 des''1*39/640 bes'1*59/960
  s1*21/160 f'1*81/640 f'1*59/480 f'1*319/640 bes'1*479/1920 bes'1*353/1920 bes'1*21/320 aes'1*47/384
  bes'1*47/384 bes'1*479/1920 des''1*59/960 bes'1*21/320 s1*47/384 f'1*47/384 f'1*61/480 f'1*319/640
  ees'1*479/1920 ees'1*353/1920 ees'1*21/320 <ees bes>1*47/384 ees'1*119/320 f'1*59/960 ees'1*21/320
  des'1*47/384 s1*557/640 c1*61/480 s1*331/384 ges1*81/640 ees1*59/480 s1*403/640 <bes, f>1*47/384
  s1*61/480 <bes, aes>1*61/480 s1*47/384 c1*81/640 s1*119/320 aes1*59/960 s1*59/960 aes1*21/320
  s1*39/640 aes1*47/384 s1*1193/1920 <bes' c''>1*1907/1920 s1*119/40 bes'1*1907/1920 s1*2041/960
  ees'1*119/320 aes'1*479/960 f'1*39/640 ees'1*21/320 f'1*59/960 aes'1*59/960 bes'1*39/640 c''1*59/960
  bes'1*21/320 aes'1*39/640 f'1*59/960 aes'1*21/320 f'1*59/960 ees'1*7/64 des'1*21/320 c'1*39/640
  bes1*59/960 bes1*319/640 bes1*61/480 bes1*61/480 des'1*47/384 ees'1*81/640 f'1*161/320 f'1*479/960
  f'1*383/384 f1*61/480 s1*289/384 des'1*47/384 s1*39/640 aes1*7/40 ees'1*59/960 des'1*21/320
  bes1*59/960 aes1*21/320 bes1*81/640 bes1*731/1920 bes'1*61/480 bes'1*47/384 aes'1*479/1920 f'1*239/960
  f1*59/960 ees1*59/960 f1*39/640 aes1*59/960 bes1*81/640 des'1*59/480 bes1*39/640 aes1*59/960
  bes1*39/640 aes1*21/320 f1*479/1920 f1*61/480 aes1*47/384 s1*4897/1920 ees1*21/320 s1*59/960
  aes1*39/640 s1*59/960 aes1*59/960 s1*21/320 ees1*39/640 s1*633/640 bes'1*319/640 c''1*949/1920
  s1*3709/960 ees1*81/640 s1*2413/480 aes'1*21/320 s1*203/320 <bes, des bes>1*47/384
  <bes, des bes>1*61/480 ees'1*39/640 des'1*59/960 <ees ges>1*47/384 <ees, ees ges>1*47/384
  <ees ges>1*47/384 <ees, ees ges>1*61/480 <ees, ees ges>1*47/384 <ees, ees ges>1*47/384
  <ees, ees ges>1*59/480 ees'1*39/640 des'1*21/320 <ees ges>1*47/384 <ees, ees ges>1*61/480
  <ees ges>1*47/384 <ees, ees ges>1*61/480 <ees, ees ges>1*47/384 <ees, ees ges>1*61/480
  <ees, ees ges>1*47/384 aes'1*81/640 <bes bes'>1*59/480 <des' des''>1*81/640 <bes bes'>1*47/384
  <f, c aes c'>1*479/1920 <f, c aes c'>1*479/1920 <bes,, des bes des' bes'>1*1907/1920
  <bes,, des bes des' bes'>1*479/1920 <bes,, des bes des' bes'>1*487/1920
  <bes,, des bes des' bes'>1*81/640 <bes,, des bes des' bes'>1*61/480
}

stringsPlaybackTwo = \fixed c' {
  s1*9559/1920 bes,,1*1907/1920 s1*161/160 ges,1*479/960 s1*2947/160 bes1*47/96 bes1*479/960
  bes,1*161/320 s1*56/5 ees1*47/384 ees1*47/384 s1*11777/960 f1*59/960 s1*26527/1920 bes'1*81/640
  aes'1*59/480 bes'1*319/640 s1*12113/640 <ees, ees ges>1*47/384 s1*331/384 <ees, ees ges>1*81/640
  s1*2629/1920 aes'1*479/960
}

stringsPlaybackThree = \fixed c' {
  s1*9991/384 des'1*47/384 s1*119/320 des'1*47/384 s1*59/960 des'1*21/320
}


drumPartPlayback = \drummode {
  s1*2394/1920
  <bd tomfl tamb>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*229/1920 <bd tomfl tamb>1*15/1920
  s1*220/1920 tomfl1*15/1920 s1*229/1920 <bd tomfl tamb>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*228/1920 <bd tomfl tamb>1*15/1920
  s1*221/1920 tomfl1*15/1920 s1*228/1920 <bd tomfl tamb>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*221/1920 <bd tomfl tamb>1*15/1920 s1*228/1920
  tomfl1*15/1920 s1*220/1920 <bd tomfl tamb>1*15/1920 s1*229/1920 tomfl1*15/1920 s1*220/1920 <bd tomfl tamb>1*15/1920 s1*220/1920
  tomfl1*15/1920 s1*221/1920 <bd tomfl tamb>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920
  <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*229/1920
  <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*221/1920 <bd tomfl>1*15/1920 s1*228/1920
  <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*221/1920 <bd tomfl>1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*220/1920
  <bd tomfl>1*15/1920 s1*221/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920
  <bd tomfl>1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920
  <bd tomfl>1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*229/1920
  <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920
  <bd tomfl>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920
  <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920 tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*220/1920
  tomfl1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*221/1920
  tomfl1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920
  tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920 tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920
  tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920 tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*228/1920
  tomfl1*15/1920 s1*221/1920 <bd tomfl>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*221/1920
  tomfl1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*229/1920 tomfl1*15/1920 s1*220/1920 bd1*15/1920 s1*229/1920
  hhc1*15/1920 s1*228/1920 bd1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920 bd1*15/1920 s1*220/1920
  hhc1*15/1920 s1*220/1920 bd1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920 bd1*15/1920 s1*229/1920
  hhc1*15/1920 s1*8561/1920
  hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*228/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920
  hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*228/1920 hhc1*15/1920 s1*221/1920 hhc1*15/1920 s1*228/1920
  hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920
  hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*220/1920
  hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920 cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*229/1920
  cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*228/1920 cymra1*15/1920 s1*221/1920 cymra1*15/1920 s1*228/1920
  cymra1*15/1920 s1*229/1920 cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*229/1920 cymra1*15/1920 s1*228/1920
  cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*229/1920 cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*229/1920
  cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*229/1920 cymra1*15/1920 s1*13114/1920
  <tomfl tomfh>1*15/1920 s1*228/1920 <tomfl tomfh>1*15/1920 s1*221/1920 <tomfl tomfh>1*15/1920 s1*228/1920
  <tomfl tomfh>1*15/1920 s1*220/1920 <tomfl tomfh>1*15/1920 s1*229/1920 <tomfl tomfh>1*15/1920 s1*220/1920 <tomfl tomfh>1*15/1920 s1*229/1920
  <tomfl tomfh>1*15/1920 s1*220/1920 <tomfl tomfh>1*15/1920 s1*229/1920 <tomfl tomfh>1*15/1920 s1*220/1920 <tomfl tomfh>1*15/1920 s1*228/1920
  <tomfl tomfh>1*15/1920 s1*221/1920 <tomfl tomfh>1*15/1920 s1*228/1920 <tomfl tomfh>1*15/1920 s1*220/1920 <tomfl tomfh>1*15/1920 s1*229/1920
  <tomfl tomfh>1*15/1920 s1*220/1920 <tomfl tomfh>1*15/1920 s1*229/1920 tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920
  tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920
  tomfl1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*221/1920 tomfl1*15/1920 s1*228/1920 bd1*15/1920 s1*220/1920
  sn1*15/1920 s1*464/1920 sn1*15/1920 s1*464/1920
  sn1*15/1920 s1*464/1920 sn1*15/1920 s1*12870/1920
  hhc1*15/1920 s1*229/1920
  hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*229/1920
  hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*228/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920
  hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*228/1920 hhc1*15/1920 s1*221/1920 hhc1*15/1920 s1*220/1920
  hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920
  hhc1*15/1920 s1*229/1920 cymra1*15/1920 s1*228/1920 cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*229/1920
  cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*229/1920 cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*229/1920
  cymra1*15/1920 s1*220/1920 cymra1*15/1920 s1*228/1920 cymra1*15/1920 s1*6210/1920
  bd1*15/1920 s1*228/1920 bd1*15/1920 s1*221/1920 bd1*15/1920 s1*228/1920 bd1*15/1920 s1*220/1920
  bd1*15/1920 s1*221/1920 bd1*15/1920 s1*228/1920 bd1*15/1920 s1*220/1920 bd1*15/1920 s1*229/1920
  bd1*15/1920 s1*220/1920 bd1*15/1920 s1*229/1920 bd1*15/1920 s1*220/1920 bd1*15/1920 s1*220/1920
  bd1*15/1920 s1*229/1920 bd1*15/1920 s1*220/1920 bd1*15/1920 s1*229/1920 bd1*15/1920 s1*220/1920
  bd1*15/1920 s1*464/1920 <bd tomfl>1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*220/1920
  <bd tomfl>1*15/1920 s1*221/1920 <bd tomfl>1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920
  <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*220/1920
  <bd tomfl>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920
  <bd tomfl>1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*221/1920 <bd tomfl>1*15/1920 s1*228/1920 tomfl1*15/1920 s1*220/1920
  <bd tomfl>1*15/1920 s1*229/1920 tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*229/1920
  tomfl1*15/1920 s1*220/1920 tomfl1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*221/1920 tomfl1*15/1920 s1*220/1920
  <bd tomfl>1*15/1920 s1*102/1920 bd1*15/1920 s1*111/1920 tomfl1*15/1920 s1*221/1920 <bd tomfl>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*228/1920
  tomfl1*15/1920 s1*221/1920 tomfl1*15/1920 s1*228/1920 <bd tomfl>1*15/1920 s1*220/1920 tomfl1*15/1920 s1*221/1920
  <bd tomfl>1*15/1920 s1*237/1920 tomfl1*15/1920 s1*228/1920 tomfl1*15/1920 s1*220/1920 tomfl1*15/1920 s1*229/1920
  tomfl1*15/1920 s1*229/1920 tomfl1*15/1920 s1*220/1920 tomfl1*15/1920 s1*228/1920 tomfl1*15/1920 s1*221/1920
  tomfl1*15/1920 s1*228/1920 tomfl1*15/1920 s1*220/1920 tomfl1*15/1920 s1*221/1920 tomfl1*15/1920 s1*228/1920
  tomfl1*15/1920 s1*220/1920 tomfl1*15/1920 s1*229/1920 tomfl1*15/1920 s1*220/1920 tomfl1*15/1920 s1*229/1920
  tomfl1*15/1920 s1*220/1920 tomfl1*15/1920 s1*220/1920 <bd sn tomfh>1*15/1920 s1*220/1920 <bd sn tomfh>1*15/1920 s1*229/1920
  <bd sn tomfh>1*15/1920 s1*220/1920 <bd sn tomfh>1*15/1920 s1*220/1920 <bd sn tomfh>1*15/1920 s1*229/1920 <bd sn tomfh>1*15/1920 s1*220/1920
  <bd sn tomfh>1*15/1920 s1*229/1920 <bd sn tomfh>1*15/1920 s1*220/1920 <bd hhc>1*15/1920 s1*229/1920 <sn hhc>1*15/1920 s1*220/1920
  <bd hhc>1*15/1920 s1*220/1920 <sn hhc>1*15/1920 s1*229/1920 <bd hhc>1*15/1920 s1*220/1920 <sn hhc>1*15/1920 s1*228/1920
  <bd hhc>1*15/1920 s1*221/1920 <sn hhc>1*15/1920 s1*228/1920 <bd hhc>1*15/1920 s1*220/1920 <sn hhc>1*15/1920 s1*4253/1920
  sn1*15/1920 s1*228/1920 bd1*15/1920 s1*220/1920 sn1*15/1920 s1*229/1920 bd1*15/1920
  s1*229/1920 sn1*15/1920 s1*220/1920 bd1*15/1920 s1*228/1920 sn1*15/1920 s1*229/1920 bd1*15/1920
  s1*220/1920 sn1*15/1920 s1*229/1920 bd1*15/1920 s1*228/1920 sn1*15/1920 s1*221/1920 bd1*15/1920
  s1*228/1920 sn1*15/1920 s1*229/1920 bd1*15/1920 s1*220/1920 sn1*15/1920 s1*220/1920 bd1*15/1920
  s1*220/1920 sn1*15/1920 s1*221/1920 bd1*15/1920 s1*228/1920 sn1*15/1920 s1*229/1920 bd1*15/1920
  s1*228/1920 sn1*15/1920 s1*221/1920 bd1*15/1920 s1*228/1920 sn1*15/1920 s1*220/1920 bd1*15/1920 s1*229/1920
  sn1*15/1920 s1*220/1920 bd1*15/1920 s1*229/1920 sn1*15/1920 s1*220/1920 bd1*15/1920 s1*229/1920
  sn1*15/1920 s1*220/1920 bd1*15/1920 s1*228/1920 sn1*15/1920 s1*221/1920 bd1*15/1920 s1*220/1920
  sn1*15/1920 s1*228/1920 bd1*15/1920 s1*229/1920 sn1*15/1920 s1*439/1920
  hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*228/1920 hhc1*15/1920 s1*221/1920 hhc1*15/1920 s1*228/1920
  hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920
  hhc1*15/1920 s1*228/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920
  hhc1*15/1920 s1*228/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920
  hhc1*15/1920 s1*4756/1920
  sn1*15/1920 s1*472/1920 sn1*15/1920 s1*472/1920
  sn1*15/1920 s1*229/1920 sn1*15/1920 s1*464/1920 sn1*15/1920 s1*464/1920
  sn1*15/1920 s1*5957/1920
  <sn hhc>1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920
  <sn hhc>1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920 <sn hhc>1*15/1920 s1*220/1920 hhc1*15/1920 s1*228/1920
  <sn hhc>1*15/1920 s1*221/1920 hhc1*15/1920 s1*228/1920 <sn hhc>1*15/1920 s1*220/1920 hhc1*15/1920 s1*221/1920
  <sn hhc>1*15/1920 s1*228/1920 hhc1*15/1920 s1*220/1920 <sn hhc>1*15/1920 s1*221/1920 hhc1*15/1920 s1*220/1920
  <sn hhc>1*15/1920 s1*220/1920 hhc1*15/1920 s1*220/1920 <sn hhc>1*15/1920 s1*464/1920
  sn1*15/1920 s1*472/1920 sn1*15/1920 s1*456/1920
  sn1*15/1920 s1*463/1920 sn1*15/1920 s1*456/1920
  sn1*15/1920 s1*464/1920 sn1*15/1920 s1*472/1920
  sn1*15/1920 s1*464/1920 sn1*15/1920 s1*463/1920
  sn1*15/1920 s1*456/1920 sn1*15/1920 s1*464/1920
  sn1*15/1920 s1*463/1920 sn1*15/1920 s1*464/1920
  sn1*15/1920 s1*456/1920 sn1*15/1920 s1*463/1920
  sn1*15/1920 s1*464/1920 sn1*15/1920 s1*464/1920
  sn1*15/1920 s1*4765/1920
  hhc1*15/1920 s1*228/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*229/1920
  hhc1*15/1920 s1*228/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920
  hhc1*15/1920 s1*229/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*229/1920
  hhc1*15/1920 s1*220/1920 hhc1*15/1920 s1*9536/1920
  <bd tomfl tamb>1*15/1920 s1*228/1920 tomfl1*15/1920 s1*221/1920 <tomfl tamb>1*15/1920 s1*228/1920
  tomfl1*15/1920 s1*220/1920 <tomfl tamb>1*15/1920 s1*221/1920 tomfl1*15/1920 s1*228/1920 <tomfl tamb>1*15/1920 s1*220/1920
  tomfl1*15/1920 s1*229/1920 <bd tomfl tamb>1*15/1920 s1*220/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl tamb>1*15/1920 s1*229/1920
  <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl tamb>1*15/1920 s1*229/1920 <bd tomfl>1*15/1920 s1*220/1920 <bd tomfl tamb>1*15/1920 s1*229/1920
  <bd tomfl>1*15/1920 s1*220/1920 <bd tamb cymrb>1*15/1920 s1*464/1920 tamb1*15/1920 s1*472/1920
  tamb1*15/1920 s1*228/1920 tamb1*15/1920 s1*229/1920
}

\score {
  \new StaffGroup <<
    \new Staff \with { instrumentName = "Voice" shortInstrumentName = "V." } {
      \pitchedScoreTime \tempo 4 = 105
      \vocalLine
    }
    \new Staff \with { instrumentName = "Strings" shortInstrumentName = "Str." } {
      \pitchedScoreTime
      \strings
    }
    \new Staff \with { instrumentName = "Acoustic guitar" shortInstrumentName = "Gt." } {
      \pitchedScoreTime \clef "treble_8"
      \guitar
    }
    \new Staff \with { instrumentName = "Double bass" shortInstrumentName = "Db." } {
      \pitchedScoreTime \clef bass
      \transpose c c' \bassLine
    }
    \new DrumStaff \with { instrumentName = "Drums" shortInstrumentName = "Dr." drumStyleTable = #transcribedDrumStyle } {
      \scoreTime
      \drumPart
    }
  >>
  \layout {
    indent = 24\mm
    \context {
      \Staff
      \RemoveAllEmptyStaves
    }
    \context {
      \DrumStaff
      \RemoveAllEmptyStaves
    }
  }
}

\score {
  <<
    \new Staff \with { midiInstrument = "choir aahs" instrumentName = "Voice" } {
      \scoreTime
      \set Staff.midiExpression = #(/ 96 100)
      \vocalLinePlayback
    }
    \new Staff \with { midiInstrument = "acoustic guitar (nylon)" instrumentName = "Acoustic guitar" } {
      \scoreTime
      \set Staff.midiExpression = #(/ 67 100)
      \guitarPlayback
    }
    \new Staff \with { midiInstrument = "acoustic bass" instrumentName = "Double bass" } {
      \scoreTime
      \set Staff.midiExpression = #(/ 86 100)
      \bassLinePlayback
    }
    \new Staff \with { midiInstrument = "string ensemble 1" instrumentName = "Strings" } {
      \scoreTime
      \set Staff.midiExpression = #(/ 78 100)
      <<
        \new Voice { \stringsPlaybackOne }
        \new Voice { \stringsPlaybackTwo }
        \new Voice { \stringsPlaybackThree }
      >>
    }
    \new DrumStaff \with { instrumentName = "Drums" } {
      \drumPartPlayback
    }
  >>
  \midi {
    \tempo 4 = 105
    \context {
      \Score
      midiChannelMapping = #'staff
      midiMinimumVolume = #(/ 100.25 127)
      midiMaximumVolume = #(/ 100.25 127)
    }
  }
}
