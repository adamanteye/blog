\version "2.24.4"

% Direct transcription of muscriptor-large-full.mid (10 note tracks).
% The notation aligns the MIDI events to the recorded pulse in 2/4.
% The playback block preserves the source start and end ticks and GM programs.
% The source velocity of 100 is the default. A whole note has 1920 source ticks.

\header {
  title = \markup \override #'(font-name . "Source Han Serif") "いとしあの星"
  subtitle = \markup \override #'(font-name . "Source Han Serif") "総譜"
  composer = \markup \override #'(font-name . "Source Han Serif") "服部良一"
  poet = \markup \override #'(font-name . "Source Han Serif") "サトウハチロー"
  tagline = ##f
}

#(set-global-staff-size 16)
#(ly:set-option 'point-and-click #f)

\paper {
  #(set-paper-size "a4landscape")
  page-breaking = #(if (eq? (ly:get-option 'backend) 'svg)
                      ly:one-page-breaking
                      ly:optimal-breaking)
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

% Notated tracks.
electricGuitarOne = \fixed c' {
  % Measure 1
  bes4 bes8. <bes,, f, bes, des f bes>16 |
  <bes,, f, aes, bes, des f aes>8 bes4. |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f aes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  bes4 bes8. <bes,, f, bes, des f bes>16 |
  <bes,, f, aes, bes, des f aes>8 bes4. |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f aes>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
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
  <bes,, f, bes, des ees f>8 <bes,, f, bes, des f>8 <bes,, f, aes, bes, des f aes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, c des f c'>8 <bes,, f, bes, des f des'>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <f,, c, f, aes, c>8 <f,, c, f, aes, c>8 <f,, c, f, aes, c f aes>8 <f,, c, f, aes, bes, c f bes>8 |
  bes2 |
  <bes,, f, bes, d f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  % Measure 25
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  % Measure 33
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 |
  <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 |
  <des, aes, des f aes>8 <des, aes, des f aes>8 <c, g, c e g>8 <c, g, c e g>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <a,, e, a, c e a>8 <a,, e, a, c e a>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  % Measure 41
  <des, aes, des f aes>8 <des, aes, des f aes>8 <des, aes, des f aes>8 <des, aes, des f aes>8 |
  <f, c f a>8 <ees, bes, c ees f a>8 <des, aes, c des f a>8 <c, g, c ees f a>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f aes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f aes>8 |
  <bes,, f, bes, des>2~ |
  <bes,, f, bes, des>2 |
  <bes,, f, bes, des f bes>8 bes4.~ |
  bes2 |
  % Measure 49
  bes'16 des''16 bes'8. aes'16 <bes,, bes, bes'>8 |
  f'16 aes'16 f,8 f'16 ees'16 <f, f'>8 |
  des'16 ees'16 <des, des>8 f'8 <f, f f'>8 |
  <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 |
  <bes, des f bes>8 <bes, des f bes des'>8 <bes, des f bes ees'>8 <bes, des f bes f'>8 |
  <bes, des f bes ees'>8 <bes, des f bes des'>8 <bes, des f bes>8 <bes, des f bes>8 |
  <bes, des f>8 <bes, des f aes bes>8 <bes, des f bes>8 <bes, des f bes>8 |
  <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 |
  % Measure 57
  <bes,, bes, des f bes>8 <des, bes, des f bes>8 <ees, bes, des f bes>8 <f, bes, des f bes>8 |
  <ees, bes, des f bes>8 <des, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes, des f bes>8 <aes,, bes, des f bes>8 <f,, bes, des f bes>8 <f,, bes, des f bes>8 |
  bes,,4. <bes,, bes, des f>8 |
  bes2~ |
  bes2 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  bes2 |
  % Measure 65
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des f>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  % Measure 73
  <bes,, bes, des f bes>8 <bes, des f bes>8 <bes,, bes, des f bes>8 <bes, des f bes>8 |
  <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 <bes, des f bes>8 |
  <aes, c ees aes>8 <aes, c ees aes>8 <aes, c ees aes>8 <aes, c ees aes>8 |
  <aes, c ees aes>8 <aes, c ees aes>8 <aes, c ees aes>8 <aes, c ees aes>8 |
  <des, des f aes>8 <des, des f aes>8 <c, c f aes>8 <c, c f aes>8 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <a,, a, c ees f>8 <a,, a, c ees f>8 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des ees f>8 <bes,, bes, des f>8 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des ees f>8 |
  % Measure 81
  <des, aes, des f>8 <des, aes, des f>8 <des, aes, des f>8 <des, aes, des ees f>8 |
  <f, c f a>8 <ees, a, c f>8 <des, aes, des f>8 <c, aes, c ees f>8 |
  <bes,, f>8 <bes, des f>8 <f,, bes>8 <bes, des f aes>8 |
  <bes,, bes>8 bes4. |
  f,2~ |
  f,2 |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  % Measure 89
  bes'4 bes'8. <bes bes'>16 |
  <bes,, bes, des ees aes bes aes'>8 <bes,, bes, des f bes bes'>8 bes'4 |
  <bes,, bes, des f>8 <bes,, bes, des f aes bes aes'>8 <bes,, bes, des f bes f'>8 <bes,, bes, des f bes f'>8 |
  f'2 |
  bes'4 bes'8. <bes,, bes, des f bes bes'>16 |
  <bes,, aes, des f aes bes aes'>8 <bes,, bes, des f bes bes'>8 bes'4 |
  <bes,, bes, des f>8 <bes,, bes, des f aes bes aes'>8 <bes,, bes, des f bes f'>8 <bes,, bes, des f bes f'>8 |
  f'2 |
  % Measure 97
  ees'4 ees'8. ees'16 |
  <ees, bes, ees ges bes des'>8 ees'4. |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes des'>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  bes2 |
  <bes,, bes, des f bes>8 <bes,, bes, c des f c'>8 <bes,, bes, des f des'>8 <bes,, bes, des f bes>8 |
  f,2 |
  <ees, bes, ees ges>8 <ees, bes, ees f ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 105
  <bes,, f, bes, des ees f>8 <bes,, f, bes, des f>8 <bes,, f, aes, bes, des f aes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, c des f c'>8 <bes,, f, bes, des f des'>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <f,, c, aes, c>8 <f,, c, aes, c>8 <f,, c, f, aes, c f aes>8 <f,, c, f, aes, bes, c f bes>8 |
  bes2 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  % Measure 113
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  % Measure 121
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 |
  <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 |
  <des, aes, des f aes>8 <des, aes, des f aes>8 <c, g, c e g>8 <c, g, c e g>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>4 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 129
  <des, aes, des f aes>8 <des, aes, des f aes>8 <des, aes, des f aes>8 <des, aes, des f aes>8 |
  <f, c f a>8 <ees, bes, ees f>8 <des, aes, des f>8 <c, g, c ees f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <f, c f aes>2~ |
  <f, c f aes>2 |
  <bes,, f, bes, des f>4 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 137
  <bes,, bes,>8 <bes,, bes,>8 <aes,, aes,>4 |
  <f,, f,>4 <f,, f, f>16 ees16 f16 <aes,, aes, aes>16 |
  <bes,, bes, bes>8 <des, des des'>8 <bes,, bes, bes>16 <aes,, aes, aes>16 <bes,, bes, bes>16 <aes,, aes, aes>16 |
  <f,, f, f>4 <f, c f>8 <aes, c f aes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  bes2~ |
  % Measure 145
  bes8 <bes,, f, bes, des f>8 <bes,, f, bes, des f aes>8 <bes,, f, bes, des ees f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  ees4 <bes,, f, bes, des ees f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 153
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 |
  <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 <aes,, ees, aes, c ees aes>8 |
  <des, aes, des f aes>4 c,8 <c, aes, c f aes>8 |
  bes,,8 <bes,, bes, des f bes>8 a,,8 <a,, a, c ees f a>8 |
  bes,,8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  bes,,8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  % Measure 161
  des,8 <des, aes, des f aes>8 <des, aes, des f aes>8 <des, aes, des ees f aes>8 |
  <f, c f a c'>8 <ees, bes, ees f g bes>8 <des, aes, des f aes>8 <c, g, c ees g>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 bes4 |
  bes2 |
  <f, c f aes c'>8 r4. |
  R2*3 |
  % Measure 169
  bes'16 aes'16 f'8 f'8 f'8 |
  f'2 |
  ees'16 des'16 bes8 bes8 bes8 |
  bes2 |
  ees'16 des'16 bes8 bes8 bes8 |
  bes2 |
  aes'8 bes'8 des''8 bes'8 |
  aes'2 |
  % Measure 177
  bes'2~ |
  bes'2 |
  bes'4 bes'4 |
  bes'8 bes'8 r4 |
}

electricGuitarTwo = \fixed c' {
  % Measure 1
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>16 s16 |
  s8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  des'16 bes16 s4. |
  s2 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>16 s16 |
  s8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  des'16 bes16 s4. |
  s2*10 |
  s4 bes16 <aes, aes>16 s8 |
  <f aes>16 f16 <f aes>16 f16 s4 |
  <bes,, f, bes, d f>8 <bes,, f, bes, d f>8 <bes,, f, bes, d f>8 <bes,, f, bes, d f>8 |
  s2*24 |
  aes2~ |
  aes4 aes8 bes8 |
  s8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 49
  s8 <bes,, bes,>8 s4 |
  s8 f'16 aes'16 s4 |
  s8 des'16 ees'16 s4 |
  s2*2 |
  s4 ees'16 des'16 s8 |
  <bes des'>16 bes16 s4. |
  s2*2 |
  s4 ees,16 des,16 s8 |
  des,16 bes,,16 s4. |
  <bes, des f bes>8 <bes, des f bes>8 bes4 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  s2 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  % Measure 65
  s2*19 |
  s8 <bes, des f>8 f,,8 <bes, des f>8 |
  aes8 f8 f8 ees8 |
  f4 aes8 des'8 |
  c'16 aes16 s16 des'16 ees'16 des'16 s16 aes16 |
  s2 |
  % Measure 89
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f>8 |
  s4 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes des' des''>16 <bes bes'>16 s4. |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>16 s16 |
  s4 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  <bes des''>16 <bes bes'>16 s4. |
  <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 <bes,, bes, des f bes>8 |
  % Measure 97
  <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 |
  s8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 <ees, bes, ees ges bes>8 |
  f'16 ees'16 s4. |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  s2 |
  <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 <bes,, bes, des f>8 |
  s4 aes16 f16 s8 |
  s2*2 |
  s4 bes16 <aes, aes>16 s8 |
  <f, f aes>16 <f, f>16 <f, f aes>16 <f, f>16 s4 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  s2*35 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 145
  <bes,, f, bes, des f>8 s4. |
  s16 ees16 bes16 aes16 bes16 aes16 s16 ees16 |
  s2 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 s4 |
  s2*14 |
  s4 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  s2*16 |
}

electricGuitarThree = \fixed c' {
  % Measure 1
  s2*44 |
  f8 f8 f8 ees8 |
  f4 s4 |
  s2*13 |
  s4 <bes, des f>8 s8 |
  s2*28 |
  % Measure 89
  s4. bes16 s16 |
  s2*91 |
}

electricBass = \fixed c' {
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
  <bes,,, bes,,>4 <bes,,, bes,,>8 aes,,16 aes,,16 |
  bes,,,8 bes,,8 bes,,,8 aes,,8 |
  <bes,,, bes,,>8 aes,,8 bes,,,4 |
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

stringsOne = \fixed c' {
  % Measure 1
  <bes bes'>4 <bes bes'>8. <bes bes'>16 |
  <aes aes'>8 <bes bes'>4. |
  <des' des''>16 <bes bes'>16 <aes aes'>8 <f f'>8 <f f'>8 |
  <f f'>2 |
  <bes bes'>4 <bes bes'>8. <bes bes'>16 |
  <aes aes'>8 <bes bes'>4. |
  <des' des''>16 <bes bes'>16 <aes aes'>8 <f f'>8 <f f'>8 |
  <f f'>2 |
  % Measure 9
  <ees, ees ees'>4 <ees, ees ees'>8. <ees, ees ees'>16 |
  <des, des des'>8 <ees, ees ees'>4. |
  bes,,2~ |
  bes,,2 |
  <bes,, bes,>8 <c, c>8 <des, des>8 <bes,, bes,>8 |
  <f, f>2 |
  ges,2 |
  <f, f>2 |
  % Measure 17
  <ees, ees>8 <f, f>8 <aes, aes>8 <bes, bes>8 |
  <c c'>8 <des des'>8 <bes, bes>16 <aes, aes>16 <f, f>8 |
  <aes aes'>16 <f f'>16 <aes aes'>16 <f f'>16 <aes aes'>8 <bes bes'>8 |
  <bes bes'>2 |
  <bes bes'>2 |
  <bes bes'>2~ |
  <bes bes'>2 |
  R2*13 |
  <f f'>16 <ees ees'>16 <f f'>16 <aes aes'>16 <bes bes'>16 <c' c''>16 <bes bes'>16 <aes aes'>16 |
  <f f'>16 <aes aes'>16 <f f'>16 <ees ees'>16 <f f'>4 |
  <bes, bes>2 |
  <bes, bes>8 <bes, bes>8 <des des'>8 <ees ees'>8 |
  % Measure 41
  <f f'>2 |
  R2*10 |
  <bes, bes>2 |
  <bes, bes>2 |
  <bes, bes>2 |
  <bes, bes>2 |
  <bes, bes>8 <bes, bes>8 <bes, bes>8 <bes, bes>8 |
  % Measure 57
  <bes, bes>8 <des des'>8 <ees ees'>8 <f f'>8 |
  <ees ees'>8 <des des'>8 <ees ees'>16 <des des'>16 <bes, bes>8 |
  <des des'>16 <bes, bes>16 <aes, aes>8 <f, f>8 <f, f>8 |
  <bes, bes>2 |
  <bes,, bes, des f bes bes''>2~ |
  <bes,, bes, des f bes bes''>2 |
  R2*12 |
  ees'2 |
  aes'2 |
  f'16 ees'16 f'16 aes'16 bes'16 c''16 bes'16 aes'16 |
  f'16 aes'16 f'16 ees'16 f'16 ees'16 des'16 c'16 |
  bes2~ |
  bes4 des'8 ees'8 |
  % Measure 81
  f'2 |
  R2*35 |
  bes'2~ |
  bes'2 |
  R2*4 |
  r8 ees'4. |
  aes'2 |
  f'16 ees'16 f'16 aes'16 bes'16 c''16 bes'16 aes'16 |
  f'16 aes'16 f'16 ees'8 des'16 c'16 bes16 |
  <f bes>2 |
  <bes, bes>8 <bes, bes>8 <des des'>8 <ees ees'>8 |
  % Measure 129
  <f f'>2 |
  <f f'>2 |
  <f f'>4 <bes bes'>8 <aes aes'>8 |
  <bes bes'>2 |
  R2*4 |
  % Measure 137
  bes'8 bes'8 aes'4 |
  f'4 r4 |
  R2*42 |
}

stringsTwo = \fixed c' {
  % Measure 1
  s2*10 |
  <f f'>16 <ees ees'>16 <des des'>8 <bes, bes>8 <bes, bes>8 |
  <bes, bes>2 |
  s2*2 |
  <ees, ees>8 <f, f>8 <aes, aes>16 <f, f>16 <ees, ees>8 |
  s2*165 |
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

singing = \fixed c' {
  % Measure 1
  R2*20 |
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
  R2*20 |
  f2 |
  bes2 |
  % Measure 65
  aes8 f8 f4 |
  <ees f>8 f16 aes16 bes16 aes16 f16 ees16 |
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
  R2*19 |
  <bes' c''>2~ |
  <bes' c''>2 |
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
  R2*44 |
}

flutes = \fixed c' {
  % Measure 1
  R2*28 |
  bes''2 |
  c''2 |
  R2*38 |
  bes''4 bes'8 f'8 |
  c''8 bes'8 c''4 |
  R2*110 |
}

horn = \fixed c' {
  % Measure 1
  R2*130 |
  <f f'>2~ |
  <f f'>2 |
  f8 r4. |
  R2*47 |
}

synthLead = \fixed c' {
  % Measure 1
  R2*133 |
  r4. des'8 |
  bes16 aes8. ees'16 des'16 bes16 aes16 |
  bes8 bes4. |
  % Measure 137
  bes'8 bes'8 aes'4 |
  f'4 f16 ees16 f16 aes16 |
  bes8 des'8 bes16 aes16 bes16 aes16 |
  f4 f8 aes8 |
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
  bes4 <bes, des bes>8 <bes, des bes>8 |
  <ees, ees ges>8 <ees ges>8 <ees, ees ges>8 <ees ges>8 |
  <ees, ees ges>8 <ees, ees ges>8 <ees, ees ges>8 <ees, ees ges>8 |
  <ees, ees ges>8 <ees ges>8 <ees, ees ges>8 <ees ges>8 |
  <ees, ees ges>8 <ees, ees ges>8 <ees, ees ges>8 <ees, ees ges>8 |
  r8 bes8 des'8 bes8 |
  <f, c aes c'>4 <f, c aes c'>4 |
  % Measure 177
  <bes,, des bes des'>2~ |
  <bes,, des bes des'>2 |
  <bes,, des bes des'>4 <bes,, des bes des'>4 |
  <bes,, des bes des'>8 <bes,, des bes des'>8 r4 |
}

synthPad = \fixed c' {
  % Measure 1
  R2*148 |
  bes'2 |
  c''2 |
  R2*30 |
}

acousticGuitar = \fixed c' {
  % Measure 1
  R2*166 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  % Measure 169
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 <bes,, f, bes, des f>8 |
  <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 |
  <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 |
  <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 |
  <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 |
  <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 <ees, bes, ees ges>8 |
  <f, c f aes c'>8 <f, c f aes c'>8 <f, c f aes c'>8 <f, c f aes c'>8 |
  % Measure 177
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 |
  <bes,, f, bes, des f bes>4 <bes,, f, bes, des f bes>4 |
  <bes,, f, bes, des f bes>8 <bes,, f, bes, des f bes>8 r4 |
}

% Full MIDI playback with unquantized note timing.
electricGuitarPlaybackOne = \fixed c' {
  s1*17/1920 bes1*479/1920 bes1*361/1920 <bes,, f, bes, des f bes>1*117/1920
  <bes,, f, aes, bes, des f aes>1*244/1920 bes1*714/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f aes>1*227/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*243/1920 bes1*479/1920
  bes1*353/1920 <bes,, f, bes, des f bes>1*118/1920 <bes,, f, aes, bes, des f aes>1*243/1920
  bes1*714/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f aes>1*236/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*244/1920 <ees, bes, ees ges bes>1*244/1920
  <ees, bes, ees ges bes>1*235/1920 <ees, bes, ees ges bes>1*243/1920 <ees, bes, ees ges bes>1*236/1920 <ees, bes, ees ges bes>1*243/1920
  <ees, bes, ees ges bes>1*235/1920 <ees, bes, ees ges bes>1*236/1920 <ees, bes, ees ges bes>1*243/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*236/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*244/1920 <ees, bes, ees ges bes>1*235/1920
  <ees, bes, ees ges bes>1*244/1920 <ees, bes, ees ges bes>1*235/1920 <ees, bes, ees ges bes>1*244/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des ees f>1*235/1920
  <bes,, f, bes, des f>1*244/1920 <bes,, f, aes, bes, des f aes>1*235/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, c des f c'>1*236/1920
  <bes,, f, bes, des f des'>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 <f,, c, f, aes, c>1*235/1920
  <f,, c, f, aes, c>1*235/1920 <f,, c, f, aes, c f aes>1*244/1920 <f,, c, f, aes, bes, c f bes>1*235/1920 bes1*958/1920
  <bes,, f, bes, d f bes>1*243/1920
  <bes,, f, bes, des f bes>1*236/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*236/1920
  <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*218/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*243/1920
  <bes,, f, bes, des f bes>1*236/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*236/1920
  <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*236/1920 <bes,, f, bes, des f bes>1*243/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*227/1920
  <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*244/1920 <aes,, ees, aes, c ees aes>1*235/1920
  <aes,, ees, aes, c ees aes>1*244/1920 <aes,, ees, aes, c ees aes>1*243/1920 <aes,, ees, aes, c ees aes>1*236/1920 <aes,, ees, aes, c ees aes>1*243/1920
  <aes,, ees, aes, c ees aes>1*235/1920 <aes,, ees, aes, c ees aes>1*244/1920 <aes,, ees, aes, c ees aes>1*235/1920 <des, aes, des f aes>1*244/1920
  <des, aes, des f aes>1*235/1920 <c, g, c e g>1*244/1920 <c, g, c e g>1*235/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*244/1920 <a,, e, a, c e a>1*235/1920 <a,, e, a, c e a>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*236/1920 <bes,, f, bes, des f bes>1*243/1920
  <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <des, aes, des f aes>1*243/1920
  <des, aes, des f aes>1*235/1920 <des, aes, des f aes>1*244/1920 <des, aes, des f aes>1*235/1920 <f, c f a>1*244/1920
  <ees, bes, c ees f a>1*235/1920 <des, aes, c des f a>1*244/1920 <c, g, c ees f a>1*252/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f aes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f aes>1*236/1920 <bes,, f, bes, des>1*1915/1920
  <bes,, f, bes, des f bes>1*235/1920
  bes1*1680/1920
  bes'1*118/1920 des''1*126/1920
  bes'1*352/1920 aes'1*126/1920 <bes,, bes, bes'>1*236/1920 f'1*117/1920 aes'1*126/1920
  f,1*235/1920 f'1*118/1920 ees'1*126/1920 <f, f'>1*235/1920 des'1*118/1920 ees'1*117/1920
  <des, des>1*244/1920 f'1*235/1920 <f, f f'>1*235/1920 <bes, des f bes>1*236/1920
  <bes, des f bes>1*235/1920 <bes, des f bes>1*243/1920 <bes, des f bes>1*236/1920 <bes, des f bes>1*235/1920
  <bes, des f bes des'>1*235/1920 <bes, des f bes ees'>1*235/1920 <bes, des f bes f'>1*235/1920 <bes, des f bes ees'>1*244/1920
  <bes, des f bes des'>1*235/1920 <bes, des f bes>1*244/1920 <bes, des f bes>1*235/1920 <bes, des f>1*244/1920
  <bes, des f aes bes>1*235/1920 <bes, des f bes>1*243/1920 <bes, des f bes>1*244/1920 <bes, des f bes>1*244/1920
  <bes, des f bes>1*235/1920 <bes, des f bes>1*243/1920 <bes, des f bes>1*236/1920 <bes,, bes, des f bes>1*243/1920
  <des, bes, des f bes>1*235/1920 <ees, bes, des f bes>1*244/1920 <f, bes, des f bes>1*235/1920 <ees, bes, des f bes>1*244/1920
  <des, bes, des f bes>1*235/1920 <bes, des f bes>1*244/1920 <bes,, bes, des f bes>1*235/1920 <bes, des f bes>1*243/1920
  <aes,, bes, des f bes>1*236/1920 <f,, bes, des f bes>1*243/1920 <f,, bes, des f bes>1*235/1920 bes,,1*723/1920
  <bes,, bes, des f>1*235/1920 bes1*1915/1920
  <bes,, bes, des f>1*235/1920
  <bes,, bes, des f>1*236/1920 <bes,, bes, des f>1*243/1920 <bes,, bes, des f>1*235/1920 bes1*958/1920
  <bes,, bes, des f bes>1*235/1920 <bes, des f bes>1*244/1920
  <bes,, bes, des f bes>1*235/1920 <bes, des f bes>1*244/1920 <bes,, bes, des f>1*235/1920 <bes, des f bes>1*235/1920
  <bes,, bes, des f bes>1*244/1920 <bes, des f bes>1*235/1920 <bes,, bes, des f bes>1*235/1920 <bes, des f bes>1*244/1920
  <bes,, bes, des f bes>1*235/1920 <bes, des f bes>1*243/1920 <bes,, bes, des f bes>1*236/1920 <bes, des f bes>1*243/1920
  <bes,, bes, des f bes>1*235/1920 <bes, des f bes>1*244/1920 <bes,, bes, des f bes>1*235/1920 <bes, des f bes>1*219/1920
  <bes,, bes, des f bes>1*243/1920 <bes, des f bes>1*235/1920 <bes,, bes, des f bes>1*244/1920 <bes, des f bes>1*235/1920
  <bes,, bes, des f bes>1*244/1920 <bes, des f bes>1*235/1920 <bes,, bes, des f bes>1*244/1920 <bes, des f bes>1*235/1920
  <bes,, bes, des f bes>1*243/1920 <bes, des f bes>1*236/1920 <bes,, bes, des f bes>1*243/1920 <bes, des f bes>1*235/1920
  <bes,, bes, des f bes>1*244/1920 <bes, des f bes>1*235/1920 <bes,, bes, des f bes>1*244/1920 <bes, des f bes>1*235/1920
  <bes,, bes, des f bes>1*244/1920 <bes, des f bes>1*226/1920 <bes, des f bes>1*244/1920 <bes, des f bes>1*244/1920
  <bes, des f bes>1*235/1920 <bes, des f bes>1*243/1920 <aes, c ees aes>1*244/1920 <aes, c ees aes>1*235/1920
  <aes, c ees aes>1*244/1920 <aes, c ees aes>1*243/1920 <aes, c ees aes>1*236/1920 <aes, c ees aes>1*243/1920
  <aes, c ees aes>1*244/1920 <aes, c ees aes>1*235/1920 <des, des f aes>1*235/1920 <des, des f aes>1*235/1920
  <c, c f aes>1*236/1920 <c, c f aes>1*235/1920 <bes,, bes, des f>1*243/1920 <bes,, bes, des f>1*244/1920
  <a,, a, c ees f>1*235/1920 <a,, a, c ees f>1*235/1920 <bes,, bes, des f>1*244/1920 <bes,, bes, des f>1*244/1920
  <bes,, bes, des ees f>1*235/1920 <bes,, bes, des f>1*243/1920 <bes,, bes, des f>1*244/1920 <bes,, bes, des f>1*235/1920
  <bes,, bes, des f>1*244/1920 <bes,, bes, des ees f>1*243/1920 <des, aes, des f>1*236/1920 <des, aes, des f>1*235/1920
  <des, aes, des f>1*235/1920 <des, aes, des ees f>1*235/1920 <f, c f a>1*244/1920 <ees, a, c f>1*235/1920
  <des, aes, des f>1*244/1920 <c, aes, c ees f>1*243/1920 <bes,, f>1*235/1920 <bes, des f>1*244/1920
  <f,, bes>1*235/1920 <bes, des f aes>1*244/1920 <bes,, bes>1*235/1920 bes1*722/1920
  f,1*1899/1920
  <bes,, bes, des f bes>1*243/1920 <bes,, bes, des f bes>1*236/1920
  <bes,, bes, des f bes>1*243/1920 <bes,, bes, des f bes>1*235/1920 <bes,, bes, des f bes>1*244/1920 <bes,, bes, des f bes>1*244/1920
  <bes,, bes, des f bes>1*235/1920 <bes,, bes, des f bes>1*243/1920 bes'1*479/1920
  bes'1*361/1920 <bes bes'>1*118/1920 <bes,, bes, des ees aes bes aes'>1*235/1920 <bes,, bes, des f bes bes'>1*244/1920
  bes'1*479/1920 <bes,, bes, des f>1*235/1920 <bes,, bes, des f aes bes aes'>1*252/1920
  <bes,, bes, des f bes f'>1*243/1920 <bes,, bes, des f bes f'>1*236/1920 f'1*957/1920
  bes'1*479/1920
  bes'1*353/1920 <bes,, bes, des f bes bes'>1*126/1920 <bes,, aes, des f aes bes aes'>1*235/1920 <bes,, bes, des f bes bes'>1*235/1920
  bes'1*479/1920 <bes,, bes, des f>1*244/1920 <bes,, bes, des f aes bes aes'>1*235/1920
  <bes,, bes, des f bes f'>1*235/1920 <bes,, bes, des f bes f'>1*244/1920 f'1*957/1920
  ees'1*479/1920
  ees'1*353/1920 ees'1*126/1920 <ees, bes, ees ges bes des'>1*235/1920 ees'1*714/1920
  <bes,, bes, des f bes>1*244/1920 <bes,, bes, des f bes des'>1*235/1920
  <bes,, bes, des f bes>1*243/1920 <bes,, bes, des f bes>1*236/1920 bes1*957/1920
  <bes,, bes, des f bes>1*235/1920 <bes,, bes, c des f c'>1*244/1920
  <bes,, bes, des f des'>1*235/1920 <bes,, bes, des f bes>1*235/1920 f,1*950/1920
  <ees, bes, ees ges>1*235/1920 <ees, bes, ees f ges>1*243/1920
  <ees, bes, ees ges>1*236/1920 <ees, bes, ees ges>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*236/1920
  <bes,, f, bes, des f>1*252/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des ees f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, aes, bes, des f aes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, c des f c'>1*243/1920 <bes,, f, bes, des f des'>1*236/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920 <f,, c, aes, c>1*236/1920 <f,, c, aes, c>1*243/1920
  <f,, c, f, aes, c f aes>1*235/1920 <f,, c, f, aes, bes, c f bes>1*244/1920 bes1*949/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*243/1920
  <bes,, f, bes, des f bes>1*236/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*227/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*236/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*227/1920
  <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*236/1920 <bes,, f, bes, des f bes>1*243/1920
  <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*236/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*243/1920
  <bes,, f, bes, des f bes>1*236/1920 <aes,, ees, aes, c ees aes>1*243/1920 <aes,, ees, aes, c ees aes>1*235/1920 <aes,, ees, aes, c ees aes>1*244/1920
  <aes,, ees, aes, c ees aes>1*235/1920 <aes,, ees, aes, c ees aes>1*244/1920 <aes,, ees, aes, c ees aes>1*235/1920 <aes,, ees, aes, c ees aes>1*244/1920
  <aes,, ees, aes, c ees aes>1*235/1920 <des, aes, des f aes>1*243/1920 <des, aes, des f aes>1*236/1920 <c, g, c e g>1*235/1920
  <c, g, c e g>1*243/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*454/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*236/1920 <bes,, f, bes, des f>1*243/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*243/1920 <des, aes, des f aes>1*244/1920 <des, aes, des f aes>1*235/1920 <des, aes, des f aes>1*244/1920
  <des, aes, des f aes>1*243/1920 <f, c f a>1*244/1920 <ees, bes, ees f>1*235/1920 <des, aes, des f>1*244/1920
  <c, g, c ees f>1*235/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*243/1920
  <bes,, f, bes, des f>1*236/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*235/1920 <f, c f aes>1*1924/1920
  <bes,, f, bes, des f>1*453/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*243/1920
  <bes,, f, bes, des f>1*244/1920 <bes,, bes,>1*244/1920 <bes,, bes,>1*235/1920 <aes,, aes,>1*479/1920
  <f,, f,>1*478/1920 <f,, f, f>1*118/1920
  ees1*118/1920 f1*117/1920 <aes,, aes, aes>1*118/1920 <bes,, bes, bes>1*243/1920 <des, des des'>1*236/1920 <bes,, bes, bes>1*117/1920
  <aes,, aes, aes>1*118/1920 <bes,, bes, bes>1*117/1920 <aes,, aes, aes>1*126/1920 <f,, f, f>1*479/1920 <f, c f>1*244/1920
  <aes, c f aes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*243/1920
  <bes,, f, bes, des f bes>1*236/1920 <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920
  <bes,, f, bes, des f bes>1*244/1920 bes1*1193/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f aes>1*243/1920
  <bes,, f, bes, des ees f>1*236/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*236/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*236/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*235/1920 ees1*479/1920 <bes,, f, bes, des ees f>1*235/1920
  <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*236/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*236/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*236/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*227/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*236/1920 <bes,, f, bes, des f>1*243/1920
  <bes,, f, bes, des f>1*235/1920 <aes,, ees, aes, c ees aes>1*236/1920 <aes,, ees, aes, c ees aes>1*243/1920 <aes,, ees, aes, c ees aes>1*235/1920
  <aes,, ees, aes, c ees aes>1*244/1920 <aes,, ees, aes, c ees aes>1*235/1920 <aes,, ees, aes, c ees aes>1*244/1920 <aes,, ees, aes, c ees aes>1*235/1920
  <aes,, ees, aes, c ees aes>1*244/1920 <des, aes, des f aes>1*462/1920 c,1*243/1920
  <c, aes, c f aes>1*244/1920 bes,,1*243/1920 <bes,, bes, des f bes>1*244/1920 a,,1*244/1920
  <a,, a, c ees f a>1*243/1920 bes,,1*235/1920 <bes,, bes, des f bes>1*236/1920 <bes,, bes, des f bes>1*235/1920
  <bes,, bes, des f bes>1*235/1920 bes,,1*235/1920 <bes,, bes, des f bes>1*244/1920 <bes,, bes, des f bes>1*235/1920
  <bes,, bes, des f bes>1*235/1920 des,1*244/1920 <des, aes, des f aes>1*243/1920 <des, aes, des f aes>1*236/1920
  <des, aes, des ees f aes>1*243/1920 <f, c f a c'>1*235/1920 <ees, bes, ees f g bes>1*244/1920 <des, aes, des f aes>1*244/1920
  <c, g, c ees g>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 bes1*479/1920
  bes1*949/1920
  <f, c f aes c'>1*244/1920 s1*3561/1920
  bes'1*118/1920 aes'1*126/1920 f'1*235/1920 f'1*244/1920
  f'1*243/1920 f'1*975/1920
  ees'1*117/1920 des'1*118/1920 bes1*235/1920 bes1*235/1920
  bes1*235/1920 bes1*950/1920
  ees'1*117/1920 des'1*126/1920 bes1*235/1920 bes1*244/1920
  bes1*235/1920 bes1*958/1920
  aes'1*243/1920 bes'1*236/1920 des''1*243/1920
  bes'1*235/1920 aes'1*958/1920
  bes'1*1907/1920
  bes'1*479/1920 bes'1*487/1920
  bes'1*243/1920 bes'1*244/1920
}

electricGuitarPlaybackTwo = \fixed c' {
  s1*17/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*236/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*118/1920 s1*361/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  des'1*118/1920 bes1*117/1920 s1*1663/1920
  <bes,, f, bes, des f>1*236/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*118/1920 s1*361/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 des'1*118/1920
  bes1*117/1920 s1*10769/1920
  bes1*118/1920 <aes, aes>1*117/1920 s1*244/1920 <f aes>1*118/1920
  f1*117/1920 <f aes>1*118/1920 f1*117/1920 s1*479/1920 <bes,, f, bes, d f>1*244/1920
  <bes,, f, bes, d f>1*235/1920 <bes,, f, bes, d f>1*244/1920 <bes,, f, bes, d f>1*235/1920 s1*22949/1920
  aes1*1436/1920
  aes1*235/1920 bes1*244/1920 s1*235/1920
  <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*236/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 s1*244/1920
  <bes,, bes,>1*235/1920 s1*722/1920
  f'1*118/1920 aes'1*117/1920 s1*714/1920
  des'1*126/1920 ees'1*118/1920 s1*2839/1920
  ees'1*118/1920 des'1*126/1920 s1*235/1920 <bes des'>1*118/1920 bes1*126/1920
  s1*3116/1920
  ees,1*118/1920 des,1*126/1920 s1*235/1920 des,1*117/1920 bes,,1*126/1920
  s1*714/1920 <bes, des f bes>1*244/1920
  <bes, des f bes>1*235/1920 bes1*479/1920 <bes,, bes, des f>1*244/1920
  <bes,, bes, des f>1*235/1920 <bes,, bes, des f>1*235/1920 <bes,, bes, des f>1*244/1920 <bes,, bes, des f>1*235/1920
  <bes,, bes, des f>1*243/1920 <bes,, bes, des f>1*236/1920 <bes,, bes, des f>1*243/1920 s1*949/1920
  <bes,, bes, des f>1*244/1920
  <bes,, bes, des f>1*235/1920 <bes,, bes, des f>1*244/1920 <bes,, bes, des f>1*235/1920 s1*18396/1920
  <bes, des f>1*244/1920
  f,,1*235/1920 <bes, des f>1*243/1920 aes1*236/1920 f1*243/1920
  f1*235/1920 ees1*244/1920 f1*479/1920
  aes1*243/1920 des'1*219/1920 c'1*117/1920 aes1*126/1920 s1*118/1920
  des'1*118/1920 ees'1*117/1920 des'1*126/1920 s1*118/1920 aes1*117/1920 s1*966/1920
  <bes,, bes, des f bes>1*236/1920 <bes,, bes, des f bes>1*243/1920
  <bes,, bes, des f bes>1*235/1920 <bes,, bes, des f>1*244/1920 s1*479/1920
  <bes,, bes, des f bes>1*235/1920 <bes,, bes, des f bes>1*244/1920 <bes des' des''>1*117/1920 <bes bes'>1*118/1920 s1*731/1920
  <bes,, bes, des f bes>1*243/1920 <bes,, bes, des f bes>1*235/1920
  <bes,, bes, des f bes>1*236/1920 <bes,, bes, des f bes>1*243/1920 <bes,, bes, des f bes>1*235/1920 <bes,, bes, des f bes>1*244/1920
  <bes,, bes, des f bes>1*235/1920 <bes,, bes, des f bes>1*118/1920 s1*596/1920
  <bes,, bes, des f bes>1*244/1920 <bes,, bes, des f bes>1*235/1920 <bes des''>1*118/1920 <bes bes'>1*126/1920 s1*714/1920
  <bes,, bes, des f bes>1*243/1920 <bes,, bes, des f bes>1*235/1920
  <bes,, bes, des f bes>1*236/1920 <bes,, bes, des f bes>1*243/1920 <ees, bes, ees ges bes>1*235/1920 <ees, bes, ees ges bes>1*244/1920
  <ees, bes, ees ges bes>1*235/1920 <ees, bes, ees ges bes>1*244/1920 s1*235/1920 <ees, bes, ees ges bes>1*235/1920
  <ees, bes, ees ges bes>1*244/1920 <ees, bes, ees ges bes>1*235/1920 f'1*118/1920 ees'1*126/1920 s1*714/1920
  <bes,, bes, des f>1*243/1920 <bes,, bes, des f>1*235/1920
  <bes,, bes, des f>1*244/1920 <bes,, bes, des f>1*235/1920 s1*949/1920
  <bes,, bes, des f>1*236/1920 <bes,, bes, des f>1*235/1920
  <bes,, bes, des f>1*243/1920 <bes,, bes, des f>1*236/1920 s1*478/1920
  aes1*118/1920 f1*118/1920 s1*2646/1920
  bes1*117/1920 <aes, aes>1*126/1920 s1*235/1920 <f, f aes>1*118/1920 <f, f>1*118/1920 <f, f aes>1*126/1920 <f, f>1*117/1920
  s1*479/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*235/1920 s1*33466/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 s1*831/1920
  ees1*126/1920 bes1*118/1920 aes1*117/1920 bes1*118/1920
  aes1*118/1920 s1*126/1920 ees1*117/1920 s1*941/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 s1*14347/1920
  <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*235/1920 s1*14826/1920
}

electricGuitarPlaybackThree = \fixed c' {
  s1*42076/1920
  f1*235/1920
  f1*243/1920 f1*236/1920 ees1*243/1920 f1*479/1920
  s1*13381/1920
  <bes, des f>1*244/1920 s1*27711/1920
  bes1*126/1920 s1*86638/1920
}

electricBassPlayback = \fixed c' {
  s1*17/1920 bes,,,1*243/1920 bes,,1*236/1920 bes,,,1*243/1920 bes,,1*235/1920
  bes,,,1*244/1920 bes,,1*235/1920 bes,,,1*235/1920 bes,,1*244/1920
  bes,,,1*235/1920 bes,,1*227/1920 bes,,,1*235/1920 bes,,1*244/1920 bes,,,1*235/1920
  bes,,1*244/1920 bes,,,1*235/1920 bes,,1*243/1920 bes,,,1*236/1920
  bes,,1*243/1920 bes,,,1*235/1920 bes,,1*236/1920 bes,,,1*243/1920
  bes,,1*235/1920 bes,,,1*244/1920 bes,,1*235/1920 bes,,,1*235/1920
  bes,,1*236/1920 bes,,,1*235/1920 bes,,1*235/1920 bes,,,1*479/1920
  bes,,,1*487/1920 ees,,1*479/1920
  ees,,1*479/1920 ees,,1*243/1920
  ees,,1*235/1920 ees,,1*479/1920 bes,,,1*471/1920
  bes,,,1*470/1920 bes,,,1*487/1920
  bes,,,1*479/1920 bes,,,1*487/1920
  des,,1*479/1920 bes,,,1*479/1920
  des,,1*487/1920 ees,,1*479/1920
  ees,,1*479/1920 bes,,,1*470/1920
  bes,,,1*244/1920 s1*235/1920 bes,,,1*235/1920
  s1*244/1920 bes,,,1*235/1920 s1*243/1920 bes,,,1*236/1920
  s1*243/1920 bes,,,1*235/1920 s1*244/1920 f,,1*235/1920
  s1*235/1920 f,,1*479/1920 bes,,,1*244/1920
  s1*235/1920 bes,,,1*244/1920 s1*235/1920 bes,,,1*243/1920
  bes,,,1*236/1920 bes,,,1*478/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*487/1920
  bes,,,1*479/1920 bes,,,1*470/1920
  bes,,,1*479/1920 bes,,,1*462/1920
  bes,,,1*479/1920 bes,,,1*470/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*478/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*478/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*478/1920 bes,,,1*227/1920
  s1*244/1920 bes,,,1*243/1920 s1*244/1920 aes,,,1*235/1920
  s1*244/1920 ees,,1*243/1920 s1*236/1920 aes,,,1*243/1920
  s1*235/1920 ees,,1*244/1920 s1*235/1920 des,,1*244/1920
  s1*235/1920 c,,1*244/1920 s1*235/1920 bes,,,1*235/1920
  s1*244/1920 a,,,1*470/1920 bes,,,1*244/1920
  s1*235/1920 f,,1*243/1920 s1*236/1920 bes,,,1*243/1920
  bes,,1*244/1920 f,,1*235/1920 ees,,1*244/1920 des,,1*243/1920
  s1*235/1920 des,,1*244/1920 s1*235/1920 f,,1*244/1920
  ees,,1*235/1920 des,,1*244/1920 c,,1*252/1920 bes,,,1*470/1920
  f,,1*470/1920 bes,,,1*479/1920
  bes,,,1*471/1920 f,,1*1915/1920
  bes,,,1*479/1920
  bes,,,1*478/1920 bes,,,1*479/1920
  bes,,,1*479/1920 s1*244/1920
  bes,,1*235/1920 s1*243/1920 bes,,1*236/1920 s1*243/1920
  f,,1*235/1920 s1*244/1920 f,,1*235/1920 s1*235/1920
  des,,1*244/1920 s1*235/1920 f,,1*235/1920 bes,,,1*471/1920
  bes,,,1*479/1920 bes,,,1*470/1920
  bes,,,1*470/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*487/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*478/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*478/1920 bes,,,1*479/1920
  bes,,,1*244/1920 s1*235/1920 bes,,,1*244/1920
  s1*235/1920 bes,,,1*235/1920 s1*244/1920 bes,,,1*235/1920
  s1*243/1920 bes,,,1*236/1920 s1*243/1920 bes,,,1*235/1920
  s1*236/1920 bes,,,1*243/1920 s1*235/1920 bes,,,1*244/1920
  s1*235/1920 bes,,,1*244/1920 s1*235/1920 bes,,,1*235/1920 s1*244/1920
  bes,,,1*235/1920 s1*244/1920 bes,,,1*235/1920 s1*235/1920
  bes,,,1*244/1920 s1*235/1920 bes,,,1*235/1920 s1*244/1920
  bes,,,1*235/1920 s1*243/1920 bes,,,1*236/1920 s1*243/1920
  bes,,,1*235/1920 s1*244/1920 bes,,,1*235/1920 s1*219/1920
  bes,,,1*243/1920 s1*235/1920 bes,,,1*244/1920 s1*235/1920
  bes,,,1*244/1920 s1*235/1920 bes,,,1*244/1920 s1*235/1920
  bes,,,1*243/1920 s1*236/1920 bes,,,1*243/1920 s1*235/1920
  bes,,,1*244/1920 s1*235/1920 bes,,,1*244/1920 s1*235/1920
  bes,,,1*244/1920 s1*226/1920 bes,,,1*244/1920 s1*244/1920
  bes,,,1*235/1920 s1*243/1920 aes,,,1*244/1920 s1*235/1920
  ees,,1*244/1920 s1*243/1920 aes,,,1*236/1920 s1*243/1920
  ees,,1*244/1920 s1*235/1920 des,,1*470/1920
  c,,1*471/1920 bes,,,1*243/1920 bes,,1*244/1920
  a,,,1*235/1920 a,,1*235/1920 bes,,,1*244/1920 bes,,1*244/1920
  f,,1*235/1920 bes,,1*243/1920 bes,,,1*244/1920 bes,,1*235/1920
  f,,1*244/1920 ees,1*243/1920 des,,1*236/1920 des,1*235/1920
  des,,1*235/1920 des,1*235/1920 f,,1*244/1920 ees,,1*235/1920
  des,,1*244/1920 c,,1*243/1920 bes,,,1*479/1920
  f,,1*479/1920 bes,,,1*479/1920
  bes,,,1*478/1920 f,,1*236/1920 s1*1663/1920
  bes,,,1*243/1920 s1*236/1920
  bes,,,1*243/1920 s1*235/1920 bes,,,1*244/1920 s1*244/1920
  bes,,,1*235/1920 s1*243/1920 <bes,,, bes,,>1*479/1920
  <bes,,, bes,,>1*235/1920 aes,,1*126/1920 aes,,1*118/1920 bes,,,1*235/1920 bes,,1*244/1920
  bes,,,1*235/1920 aes,,1*244/1920 <bes,,, bes,,>1*235/1920 aes,,1*252/1920
  bes,,,1*479/1920 bes,,,1*478/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*470/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*478/1920
  bes,,,1*479/1920 ees,,1*479/1920
  ees,,1*479/1920 ees,,1*470/1920
  ees,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*478/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*470/1920 bes,,,1*471/1920
  des,,1*479/1920 ees,,1*478/1920
  ees,,1*479/1920 bes,,,1*471/1920
  bes,,,1*495/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*478/1920 f,,1*479/1920
  f,,1*479/1920 bes,,,1*479/1920
  bes,,,1*470/1920 bes,,,1*235/1920 s1*244/1920
  bes,,,1*235/1920 s1*235/1920 bes,,,1*244/1920 s1*235/1920
  bes,,,1*244/1920 s1*235/1920 bes,,,1*244/1920 s1*235/1920
  bes,,,1*235/1920 s1*244/1920 bes,,,1*235/1920 s1*243/1920
  bes,,,1*236/1920 s1*243/1920 bes,,,1*235/1920 s1*227/1920
  bes,,,1*235/1920 s1*236/1920 bes,,,1*243/1920 s1*235/1920
  bes,,,1*244/1920 s1*235/1920 bes,,,1*235/1920 s1*244/1920
  bes,,,1*235/1920 s1*244/1920 bes,,,1*235/1920 s1*244/1920
  bes,,,1*235/1920 s1*235/1920 bes,,,1*244/1920 s1*235/1920 bes,,,1*227/1920
  s1*243/1920 bes,,,1*235/1920 s1*244/1920 bes,,,1*244/1920
  s1*235/1920 bes,,,1*243/1920 s1*244/1920 bes,,,1*235/1920
  s1*244/1920 bes,,,1*243/1920 s1*236/1920 bes,,,1*243/1920
  s1*244/1920 bes,,,1*235/1920 s1*235/1920 bes,,,1*235/1920
  s1*236/1920 bes,,,1*243/1920 s1*244/1920 bes,,,1*243/1920
  s1*236/1920 aes,,,1*243/1920 s1*235/1920 ees,,1*244/1920
  s1*235/1920 aes,,,1*244/1920 s1*235/1920 ees,,1*244/1920
  s1*235/1920 des,,1*479/1920 c,,1*478/1920
  bes,,,1*698/1920
  bes,,,1*235/1920 bes,,,1*243/1920 bes,,,1*236/1920 bes,,,1*243/1920
  bes,,,1*235/1920 bes,,,1*244/1920 bes,,,1*244/1920 bes,,,1*235/1920
  bes,,,1*243/1920 des,,1*244/1920 des,,1*235/1920 des,,1*244/1920
  des,,1*243/1920 f,,1*244/1920 ees,,1*235/1920 des,,1*244/1920
  c,,1*235/1920 bes,,,1*244/1920 bes,,1*235/1920 f,,1*243/1920
  bes,,1*236/1920 bes,,,1*243/1920 bes,,1*235/1920 bes,,,1*244/1920
  bes,,1*235/1920 f,,1*244/1920 s1*1680/1920
  bes,,,1*453/1920 bes,,,1*244/1920
  s1*244/1920 bes,,,1*243/1920 s1*244/1920 bes,,,1*243/1920
  s1*244/1920 bes,,1*244/1920 bes,,1*235/1920 aes,,1*479/1920
  f,,1*478/1920 ees,,1*236/1920
  f,,1*117/1920 aes,,1*118/1920 bes,,1*243/1920 des,1*236/1920 bes,,1*117/1920
  aes,,1*118/1920 bes,,1*117/1920 aes,,1*126/1920 f,,1*479/1920 s1*479/1920
  bes,,,1*244/1920 s1*235/1920 bes,,,1*243/1920
  s1*236/1920 bes,,,1*243/1920 s1*235/1920 bes,,,1*244/1920
  s1*235/1920 bes,,,1*235/1920 s1*244/1920 bes,,,1*235/1920
  s1*244/1920 bes,,,1*235/1920 s1*235/1920 bes,,,1*244/1920
  s1*235/1920 bes,,,1*244/1920 s1*235/1920 bes,,,1*243/1920
  s1*236/1920 bes,,,1*243/1920 s1*235/1920 bes,,,1*236/1920
  s1*243/1920 bes,,,1*235/1920 s1*236/1920 bes,,,1*235/1920
  s1*235/1920 bes,,,1*235/1920 s1*244/1920 bes,,,1*235/1920
  s1*244/1920 bes,,,1*243/1920 s1*235/1920 bes,,,1*236/1920
  s1*243/1920 bes,,,1*235/1920 s1*236/1920 bes,,,1*235/1920
  s1*243/1920 bes,,,1*236/1920 s1*243/1920 bes,,,1*244/1920
  s1*235/1920 bes,,,1*244/1920 s1*243/1920 bes,,,1*235/1920
  s1*227/1920 bes,,,1*244/1920 s1*235/1920 bes,,,1*244/1920
  s1*235/1920 bes,,,1*243/1920 s1*236/1920 bes,,,1*243/1920
  s1*235/1920 aes,,,1*236/1920 s1*243/1920 ees,,1*235/1920
  s1*244/1920 aes,,,1*235/1920 s1*244/1920 ees,,1*235/1920
  s1*244/1920 des,,1*462/1920 c,,1*487/1920
  bes,,,1*487/1920 a,,,1*487/1920
  bes,,,1*471/1920 f,,1*470/1920
  bes,,,1*235/1920 bes,,1*244/1920 f,,1*235/1920
  ees,,1*235/1920 des,,1*487/1920 des,,1*236/1920
  des,,1*243/1920 f,,1*235/1920 ees,,1*244/1920 des,,1*244/1920
  c,,1*243/1920 bes,,,1*235/1920 bes,,,1*244/1920 bes,,,1*235/1920
  bes,,,1*244/1920 bes,,,1*235/1920 bes,,,1*235/1920 bes,,,1*244/1920
  bes,,,1*235/1920 f,,1*244/1920 s1*1646/1920
  bes,,,1*235/1920 s1*244/1920 bes,,,1*235/1920
  s1*244/1920 bes,,,1*235/1920 s1*243/1920 bes,,,1*236/1920
  s1*243/1920 bes,,,1*244/1920 s1*235/1920 bes,,,1*244/1920
  s1*243/1920 bes,,,1*244/1920 bes,,1*252/1920 bes,,,1*235/1920
  bes,,1*244/1920 ees,,1*235/1920 s1*235/1920 ees,,1*235/1920
  s1*235/1920 ees,,1*244/1920 s1*235/1920 ees,,1*235/1920
  s1*236/1920 ees,,1*243/1920 s1*235/1920 ees,,1*244/1920
  s1*235/1920 ees,,1*244/1920 s1*235/1920 ees,,1*244/1920
  s1*235/1920 ees,,1*243/1920 s1*236/1920 ees,,1*243/1920
  s1*235/1920 f,,1*479/1920 f,,1*479/1920
  bes,,,1*470/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*479/1920
  bes,,,1*479/1920 bes,,,1*487/1920
  bes,,,1*243/1920 bes,,,1*244/1920
}

stringsPlaybackOne = \fixed c' {
  s1*17/1920 <bes bes'>1*479/1920 <bes bes'>1*361/1920 <bes bes'>1*117/1920
  <aes aes'>1*244/1920 <bes bes'>1*714/1920
  <des' des''>1*118/1920 <bes bes'>1*117/1920 <aes aes'>1*227/1920 <f f'>1*235/1920 <f f'>1*244/1920 <f f'>1*957/1920
  <bes bes'>1*479/1920
  <bes bes'>1*353/1920 <bes bes'>1*118/1920 <aes aes'>1*243/1920
  <bes bes'>1*714/1920 <des' des''>1*118/1920
  <bes bes'>1*117/1920 <aes aes'>1*236/1920 <f f'>1*235/1920 <f f'>1*235/1920 <f f'>1*966/1920
  <ees, ees ees'>1*479/1920
  <ees, ees ees'>1*361/1920 <ees, ees ees'>1*118/1920 <des, des des'>1*243/1920
  <ees, ees ees'>1*714/1920 bes,,1*1907/1920
  <bes,, bes,>1*244/1920
  <c, c>1*243/1920 <des, des>1*235/1920 <bes,, bes,>1*244/1920 <f, f>1*966/1920
  ges,1*958/1920
  <f, f>1*949/1920
  <ees, ees>1*235/1920
  <f, f>1*244/1920 <aes, aes>1*235/1920 <bes, bes>1*243/1920 <c c'>1*236/1920
  <des des'>1*243/1920 <bes, bes>1*118/1920 <aes, aes>1*117/1920 <f, f>1*244/1920 <aes aes'>1*118/1920
  <f f'>1*117/1920 <aes aes'>1*118/1920 <f f'>1*117/1920 <aes aes'>1*244/1920 <bes bes'>1*235/1920 <bes bes'>1*958/1920
  <bes bes'>1*957/1920
  <bes bes'>1*1924/1920
  s1*12415/1920
  <f f'>1*118/1920 <ees ees'>1*126/1920
  <f f'>1*117/1920 <aes aes'>1*118/1920 <bes bes'>1*118/1920 <c' c''>1*126/1920 <bes bes'>1*117/1920 <aes aes'>1*118/1920 <f f'>1*117/1920 <aes aes'>1*118/1920
  <f f'>1*126/1920 <ees ees'>1*118/1920 <f f'>1*470/1920 <bes, bes>1*958/1920
  <bes, bes>1*243/1920
  <bes, bes>1*244/1920 <des des'>1*235/1920 <ees ees'>1*244/1920 <f f'>1*957/1920
  s1*9559/1920
  <bes, bes>1*950/1920
  <bes, bes>1*940/1920
  <bes, bes>1*958/1920
  <bes, bes>1*966/1920
  <bes, bes>1*244/1920
  <bes, bes>1*235/1920 <bes, bes>1*243/1920 <bes, bes>1*236/1920 <bes, bes>1*243/1920
  <des des'>1*235/1920 <ees ees'>1*244/1920 <f f'>1*235/1920 <ees ees'>1*244/1920
  <des des'>1*235/1920 <ees ees'>1*118/1920 <des des'>1*126/1920 <bes, bes>1*235/1920 <des des'>1*117/1920 <bes, bes>1*126/1920
  <aes, aes>1*236/1920 <f, f>1*243/1920 <f, f>1*235/1920 <bes, bes>1*958/1920
  <bes,, bes, des f bes bes''>1*1915/1920
  s1*11449/1920
  ees'1*966/1920
  aes'1*958/1920
  f'1*118/1920 ees'1*117/1920 f'1*118/1920
  aes'1*117/1920 bes'1*118/1920 c''1*118/1920 bes'1*117/1920 aes'1*118/1920 f'1*117/1920 aes'1*126/1920 f'1*118/1920
  ees'1*126/1920 f'1*118/1920 ees'1*117/1920 des'1*118/1920 c'1*117/1920 bes1*1445/1920
  des'1*244/1920 ees'1*243/1920 f'1*941/1920
  s1*33449/1920
  bes'1*1907/1920
  s1*4082/1920
  ees'1*714/1920
  aes'1*958/1920
  f'1*117/1920 ees'1*126/1920 f'1*118/1920 aes'1*118/1920 bes'1*117/1920
  c''1*118/1920 bes'1*126/1920 aes'1*117/1920 f'1*118/1920 aes'1*126/1920 f'1*118/1920 ees'1*210/1920
  des'1*126/1920 c'1*117/1920 bes1*118/1920 <f bes>1*957/1920
  <bes, bes>1*244/1920 <bes, bes>1*244/1920 <des des'>1*235/1920
  <ees ees'>1*243/1920 <f f'>1*966/1920
  <f f'>1*958/1920
  <f f'>1*479/1920 <bes bes'>1*243/1920
  <aes aes'>1*236/1920 <bes bes'>1*957/1920
  s1*3839/1920
  bes'1*244/1920 bes'1*235/1920 aes'1*479/1920
  f'1*478/1920 s1*40144/1920
}

stringsPlaybackTwo = \fixed c' {
  s1*9559/1920
  <f f'>1*118/1920
  <ees ees'>1*117/1920 <des des'>1*236/1920 <bes, bes>1*235/1920 <bes, bes>1*235/1920 <bes, bes>1*966/1920
  s1*1932/1920
  <ees, ees>1*235/1920
  <f, f>1*244/1920 <aes, aes>1*117/1920 <f, f>1*118/1920 <ees, ees>1*244/1920 s1*157256/1920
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

singingPlayback = \fixed c' {
  s1*19127/1920
  bes1*957/1920
  s1*958/1920
  f1*966/1920
  bes1*470/1920
  bes1*479/1920 aes1*244/1920
  f1*697/1920 f1*949/1920
  bes,1*479/1920
  f1*479/1920 ees1*243/1920
  f1*236/1920 des1*243/1920 bes,1*235/1920 bes,1*958/1920
  s1*958/1920
  f1*478/1920
  f1*244/1920 f1*235/1920 bes1*479/1920
  aes1*479/1920 bes1*235/1920
  bes1*118/1920 c'1*126/1920 bes1*117/1920 c'1*118/1920 bes1*117/1920 aes1*126/1920 f1*118/1920 ees1*109/1920
  f1*731/1920 ees1*722/1920
  ees1*236/1920 des1*478/1920
  ees1*479/1920 f1*1437/1920
  s1*470/1920 f1*479/1920
  ees1*243/1920 des1*236/1920 bes,1*243/1920
  bes,1*244/1920 s1*235/1920 des1*244/1920 f1*243/1920
  aes1*235/1920 aes1*118/1920 f1*126/1920 ees1*235/1920 f1*479/1920
  s1*19597/1920
  f1*949/1920
  bes1*958/1920
  aes1*235/1920 f1*244/1920
  f1*479/1920 <ees f>1*235/1920 f1*117/1920
  aes1*118/1920 bes1*126/1920 aes1*118/1920 f1*117/1920 ees1*118/1920 bes,1*479/1920
  f1*478/1920 ees1*236/1920 f1*243/1920
  ees1*118/1920 des1*117/1920 bes,1*244/1920 bes,1*454/1920
  s1*1436/1920
  f1*958/1920
  bes1*478/1920
  aes1*479/1920 bes1*244/1920 bes1*235/1920
  bes1*470/1920 f1*966/1920
  ees1*723/1920
  ees1*243/1920 des1*479/1920
  ees1*479/1920 f1*1428/1920
  s1*470/1920 f1*488/1920
  ees1*235/1920 des1*243/1920 bes,1*244/1920 des1*118/1920
  bes,1*117/1920 des1*244/1920 des1*117/1920 ees1*126/1920 f1*236/1920 aes1*235/1920
  aes1*117/1920 f1*118/1920 ees1*235/1920 f1*244/1920 f1*235/1920
  f1*244/1920 s1*243/1920 f1*479/1920
  bes1*235/1920 aes1*244/1920 bes1*235/1920 des'1*479/1920
  aes1*243/1920 s1*236/1920 f1*243/1920
  f1*235/1920 ees1*244/1920 f1*479/1920
  aes1*462/1920 bes1*1923/1920
  bes1*479/1920
  bes1*479/1920 s1*18169/1920
  <bes' c''>1*1907/1920
  f1*958/1920
  bes1*478/1920
  bes1*479/1920 aes1*462/1920
  f1*235/1920 ees1*236/1920 ees1*126/1920 f1*235/1920 aes1*117/1920
  bes1*118/1920 aes1*126/1920 f1*118/1920 ees1*117/1920 bes,1*479/1920
  f1*479/1920 ees1*353/1920 f1*126/1920
  ees1*117/1920 des1*118/1920 bes,1*235/1920 bes,1*949/1920
  c1*958/1920
  f1*966/1920
  bes1*479/1920 aes1*487/1920
  bes1*235/1920 bes1*118/1920 des'1*117/1920 bes1*118/1920
  c'1*117/1920 bes1*118/1920 aes1*118/1920 f1*730/1920
  s1*236/1920 ees1*722/1920
  ees1*235/1920 des1*479/1920 ees1*479/1920
  aes1*1655/1920
  s1*235/1920 f1*479/1920 ees1*243/1920
  des1*235/1920 bes,1*244/1920 bes,1*244/1920 des1*235/1920
  ees1*243/1920 f1*244/1920 aes1*235/1920 aes1*126/1920
  f1*118/1920 ees1*243/1920 f1*958/1920
  f1*479/1920 bes1*243/1920
  aes1*236/1920 bes1*478/1920 des'1*126/1920
  bes1*118/1920 aes1*235/1920 s1*244/1920 f1*479/1920
  ees1*243/1920 f1*479/1920 aes1*244/1920
  bes1*235/1920 bes1*1671/1920
  bes1*244/1920 s1*41580/1920
}

flutesPlayback = \fixed c' {
  s1*26762/1920
  bes''1*958/1920
  c''1*958/1920
  s1*36338/1920
  bes''1*454/1920
  bes'1*243/1920 f'1*235/1920 c''1*244/1920 bes'1*235/1920
  c''1*479/1920 s1*104706/1920
}

hornPlayback = \fixed c' {
  s1*124278/1920
  <f f'>1*1915/1920
  f1*244/1920 s1*45175/1920
}

synthLeadPlayback = \fixed c' {
  s1*127882/1920
  des'1*235/1920 bes1*117/1920 aes1*336/1920 ees'1*118/1920
  des'1*126/1920 bes1*118/1920 aes1*126/1920 bes1*243/1920 bes1*731/1920
  bes'1*244/1920 bes'1*235/1920 aes'1*479/1920
  f'1*478/1920 f1*118/1920
  ees1*118/1920 f1*117/1920 aes1*118/1920 bes1*243/1920 des'1*236/1920 bes1*117/1920
  aes1*118/1920 bes1*117/1920 aes1*126/1920 f1*479/1920 f1*244/1920
  aes1*235/1920 bes1*1915/1920
  f1*958/1920
  bes1*470/1920 bes1*479/1920
  aes1*244/1920 f1*235/1920 f1*117/1920
  aes1*126/1920 f1*118/1920 ees1*118/1920 f1*957/1920
  bes,1*235/1920 bes,1*236/1920 f1*470/1920
  ees1*479/1920 des1*479/1920
  bes,1*957/1920
  s1*949/1920
  f1*958/1920
  bes1*487/1920 aes1*462/1920
  bes1*244/1920 bes1*235/1920 bes1*244/1920
  bes1*117/1920 aes1*118/1920 f1*722/1920
  s1*235/1920 ees1*714/1920
  ees1*244/1920 des1*479/1920 ees1*353/1920
  aes1*126/1920 aes1*117/1920 f1*345/1920 f1*974/1920
  s1*487/1920
  f1*471/1920 ees1*235/1920
  des1*235/1920 bes,1*235/1920 bes,1*244/1920 des1*235/1920
  ees1*235/1920 f1*244/1920 f1*243/1920 aes1*236/1920
  ees1*243/1920 f1*966/1920
  f1*479/1920 bes1*235/1920
  aes1*244/1920 bes1*235/1920 des'1*235/1920 des'1*244/1920
  aes1*235/1920 s1*244/1920 f1*243/1920 f1*244/1920
  ees1*445/1920 f1*235/1920 aes1*235/1920
  des'1*244/1920 bes1*1915/1920
  bes1*1462/1920
  <bes, des bes>1*235/1920
  <bes, des bes>1*244/1920 <ees, ees ges>1*235/1920 <ees ges>1*235/1920 <ees, ees ges>1*235/1920
  <ees ges>1*235/1920 <ees, ees ges>1*244/1920 <ees, ees ges>1*235/1920 <ees, ees ges>1*235/1920
  <ees, ees ges>1*236/1920 <ees, ees ges>1*243/1920 <ees ges>1*235/1920 <ees, ees ges>1*244/1920
  <ees ges>1*235/1920 <ees, ees ges>1*244/1920 <ees, ees ges>1*235/1920 <ees, ees ges>1*244/1920
  <ees, ees ges>1*235/1920 s1*243/1920 bes1*236/1920 des'1*243/1920
  bes1*235/1920 <f, c aes c'>1*479/1920 <f, c aes c'>1*479/1920
  <bes,, des bes des'>1*1907/1920
  <bes,, des bes des'>1*479/1920 <bes,, des bes des'>1*487/1920
  <bes,, des bes des'>1*243/1920 <bes,, des bes des'>1*244/1920
}

synthPadPlayback = \fixed c' {
  s1*141490/1920
  bes'1*957/1920
  c''1*949/1920
  s1*28216/1920
}

acousticGuitarPlayback = \fixed c' {
  s1*158676/1920
  <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*236/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*235/1920 <bes,, f, bes, des f>1*244/1920
  <bes,, f, bes, des f>1*243/1920 <bes,, f, bes, des f>1*244/1920 <bes,, f, bes, des f>1*252/1920 <bes,, f, bes, des f>1*235/1920
  <bes,, f, bes, des f>1*244/1920 <ees, bes, ees ges>1*235/1920 <ees, bes, ees ges>1*235/1920 <ees, bes, ees ges>1*235/1920
  <ees, bes, ees ges>1*235/1920 <ees, bes, ees ges>1*244/1920 <ees, bes, ees ges>1*235/1920 <ees, bes, ees ges>1*235/1920
  <ees, bes, ees ges>1*236/1920 <ees, bes, ees ges>1*243/1920 <ees, bes, ees ges>1*235/1920 <ees, bes, ees ges>1*244/1920
  <ees, bes, ees ges>1*235/1920 <ees, bes, ees ges>1*244/1920 <ees, bes, ees ges>1*235/1920 <ees, bes, ees ges>1*244/1920
  <ees, bes, ees ges>1*235/1920 <ees, bes, ees ges>1*243/1920 <ees, bes, ees ges>1*236/1920 <ees, bes, ees ges>1*243/1920
  <ees, bes, ees ges>1*235/1920 <f, c f aes c'>1*236/1920 <f, c f aes c'>1*243/1920 <f, c f aes c'>1*235/1920
  <f, c f aes c'>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920 <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*244/1920
  <bes,, f, bes, des f bes>1*235/1920 <bes,, f, bes, des f bes>1*479/1920 <bes,, f, bes, des f bes>1*487/1920
  <bes,, f, bes, des f bes>1*243/1920 <bes,, f, bes, des f bes>1*244/1920
}

\score {
  \new StaffGroup <<
    \new Staff \with { instrumentName = "Electric guitar" shortInstrumentName = "E. Gt." } {
      \pitchedScoreTime \tempo 4 = 105
      <<
        \new Voice { \voiceOne \electricGuitarOne }
        \new Voice { \voiceTwo \electricGuitarTwo }
        \new Voice { \voiceThree \electricGuitarThree }
      >>
    }
    \new Staff \with { instrumentName = "Electric bass" shortInstrumentName = "Bass" } {
      \pitchedScoreTime \clef bass
      \electricBass
    }
    \new Staff \with { instrumentName = "Strings" shortInstrumentName = "Str." } {
      \pitchedScoreTime
      <<
        \new Voice { \voiceOne \stringsOne }
        \new Voice { \voiceTwo \stringsTwo }
      >>
    }
    \new DrumStaff \with { instrumentName = "Drums" shortInstrumentName = "Dr." drumStyleTable = #transcribedDrumStyle } {
      \scoreTime
      \drumPart
    }
    \new Staff \with { instrumentName = "Voice" shortInstrumentName = "V." } {
      \pitchedScoreTime
      \singing
    }
    \new Staff \with { instrumentName = "Flutes" shortInstrumentName = "Fl." } {
      \pitchedScoreTime
      \flutes
    }
    \new Staff \with { instrumentName = "Horn" shortInstrumentName = "Hn." } {
      \pitchedScoreTime
      \horn
    }
    \new Staff \with { instrumentName = "Synth lead" shortInstrumentName = "Lead" } {
      \pitchedScoreTime
      \synthLead
    }
    \new Staff \with { instrumentName = "Synth pad" shortInstrumentName = "Pad" } {
      \pitchedScoreTime
      \synthPad
    }
    \new Staff \with { instrumentName = "Acoustic guitar" shortInstrumentName = "A. Gt." } {
      \pitchedScoreTime
      \acousticGuitar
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
    \new Staff \with { midiInstrument = "electric guitar (jazz)" instrumentName = "Electric guitar" } {
      \scoreTime
      % Lower the guitar in the mix while retaining the source velocities.
      \set Staff.midiExpression = #0.63
      <<
        \new Voice { \electricGuitarPlaybackOne }
        \new Voice { \electricGuitarPlaybackTwo }
        \new Voice { \electricGuitarPlaybackThree }
      >>
    }
    \new Staff \with { midiInstrument = "electric bass (finger)" instrumentName = "Electric bass" } {
      \electricBassPlayback
    }
    \new Staff \with { midiInstrument = "string ensemble 1" instrumentName = "Strings" } {
      <<
        \new Voice { \stringsPlaybackOne }
        \new Voice { \stringsPlaybackTwo }
      >>
    }
    \new DrumStaff \with { instrumentName = "Drums" } {
      \drumPartPlayback
    }
    \new Staff \with {
      midiInstrument = "choir aahs"
      instrumentName = "Voice"
      midiMinimumVolume = #(/ 112.25 127)
      midiMaximumVolume = #(/ 112.25 127)
    } {
      \singingPlayback
    }
    \new Staff \with { midiInstrument = "piccolo" instrumentName = "Flutes" } {
      \flutesPlayback
    }
    \new Staff \with { midiInstrument = "french horn" instrumentName = "Horn" } {
      \hornPlayback
    }
    \new Staff \with { midiInstrument = "lead 1 (square)" instrumentName = "Synth lead" } {
      \synthLeadPlayback
    }
    \new Staff \with { midiInstrument = "pad 1 (new age)" instrumentName = "Synth pad" } {
      \synthPadPlayback
    }
    \new Staff \with { midiInstrument = "acoustic guitar (nylon)" instrumentName = "Acoustic guitar" } {
      \acousticGuitarPlayback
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
