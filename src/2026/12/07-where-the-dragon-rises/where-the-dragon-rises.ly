\version "2.24.4"

\header {
  title = "Where the Dragon Rises"
  composer = "Philip Wareborn"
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
  short-indent = 13\mm
}

scoreMeter = { \numericTimeSignature \time 4/4 }
scoreKey = { \key d \minor }

% Wood sticks and timpani occupy different keys in the orchestral drum kit.
drumPitchNames.marchsticks = #'marchsticks
drumPitchNames.marchtimpani = #'marchtimpani
midiDrumPitches.marchsticks = g,,
midiDrumPitches.marchtimpani = d

#(define ceremonialPercussionStyle
   (alist->hash-table
    '((acousticbassdrum () #f -3)
      (bassdrum () #f -3)
      (sidestick cross #f 1)
      (acousticsnare () #f 1)
      (electricsnare () #f 1)
      (marchsticks cross #f 3)
      (marchtimpani () #f -1)
      (tambourine triangle #f 4)
      (splashcymbal cross #f 5)
      (crashcymbalb xcircle #f 5))))

% The playback voices use positive and negative offsets from velocity 100.
midiVelocity =
#(define-event-function (value) (integer?)
   (make-music 'ArticulationEvent 'midi-extra-velocity (- value 100)))

% Notated parts.
trumpetsOne = \fixed c' {
  % Measure 1
  d'4 d'8 c'8 a2 |
  r8 f16 g16 a8 f8 g2 |
  r8 <d' f'>8 <d' f'>8 <f' a'>8 <d' f'>2 |
  a8 <a d'>16 <a d'>16 <g c'>8 <g c'>8 r8 d'16 d'16 d'4 |
  r8 a16 a16 a4 r8 a16 a16 a4 |
  r8 f16 f16 f8 r8 g2 |
  <e a e'>2 <e b>2 |
  <f c'>1 |
  % Measure 9
  r8 <f bes d' f'>16 <f bes d' f'>16 <f bes d' f'>8 r8 r8 <g c' e' g'>16 <g c' e' g'>16 <g c' e' g'>8 r8 |
  <f a d'>8 <a d'>16 <a d'>16 <a d'>16 <a d'>16 <a d'>16 <a d'>16 <a d'>8 r8 r8. a16 |
  <a f'>8. d'16 f'4. d'8 f'8 d'8 |
  f'8. d'16 c'4 c'4 a16 c'16 a16 g16 |
  a4 f4 f8 d'8 f'8 d'8 |
  c'4 f16 g16 a16 c'16 f'4. d'8 |
  g'2 r8 g'16 a'16 g'16 f'16 d'16 f'16 |
  d'4 c'4 a2 |
  % Measure 17
  r8 <a f'>16 <c' g'>16 <a f'>16 d'8. f4 d'8 c'8 |
  d'2 d'16. <f f'>16. <g g'>16 <a a'>16 <c' c''>16 d'16 f'16 |
  g'2 r8 g'16 a'16 g'16 f'16 d'16 <c' c''>16 |
  d'2 r8. <f f'>16 <g g'>16 <a a'>16 <c' c''>16 f'16~ |
  f'32 f'8~ f'32 d'16 f'4 f'8 d'8 f'8 d'8 |
  f'8. d'16 <c' c''>2 <a a'>16 <c' c''>16 <a a'>16 <g g'>16 |
  <a a'>8. <g g'>16 <f f'>4. d'8 <f f'>8 d'8 |
  <f c'>4 f16 g16 a16 c'16 f'4. d'8 |
  % Measure 25
  g'2 r8 g'16 a'16 g'16 f'16 d'16 f'16 |
  d'4 c'4 a2 |
  r8 a16 c'16 a16 g16 f16 g16 f4 r4 |
  r2 r8 f16 g16 a16 c'16 d'16 f'16 |
  g'2 g'8 g'16 a'16 g'16 f'16 d'16 c'16 |
  d'1 |
  d'8 d'8 d'8 c'8 a2 |
  r8 f16 g16 a8 f8 g2 |
  % Measure 33
  r8 <d' f'>8~ <d' f'>8 <f' a'>8 <d' f'>2 |
  r8 <a d'>16 <a d'>16 <g c'>8 <g c'>8 a8 a8 <d' a'>4 |
  d'8 <a d' a'>16 <d' a'>16 <d' a'>8 r8 r8 <d' a'>16 <d' a'>16 <d' a'>8 r8 |
  r8 <f d' f'>16 <f d' f'>16 <f d' f'>8 <a d'>8 <g g'>2 |
  <e a e'>2 <e g b>2 |
  <f a c'>2 <f a c'>4 r8 c'8 |
  d'8 <f bes d' f'>16 <f bes d' f'>16 <f bes d' f'>8 r8 d'8 <e g c' e' g'>16 <e g c' e' g'>16 <e g c' e' g'>8 a16 d'16 |
  <f a d'>8 <a d'>8 <a d'>16 <a d'>16 <a d'>16 <a d'>16 <a d'>32 <a d'>8 r16. r4 |
  % Measure 41
  r4 e8 f8 r2 |
  R1 |
  g'4. a'8 g'32 a'32 g'16 f'8 d'8 c'8 |
  d'1 |
  R1 |
  a'4. c''8 a'2~ |
  a'2 r2 |
  R1*39 |
}

trumpetsTwo = \fixed c' {
  % Measure 1
  s1*16 |
  % Measure 17
  s4 s16 g16 f16 g16 s2 |
  s1*16 |
  s2 s8 <d' a'>16 <d' a'>16 a8 s8 |
  s1 |
  s2 d'4 d'8 c'16 d'16 |
  c'16 c'16 c'16 d'16 c'8 c'8 s2 |
  s1*49 |
}

hornsOne = \fixed c' {
  % Measure 1
  <a, d>4 <a, d>8 <g, c>8 <a, d>2 |
  r8 g,8 a,8 <f, c>8 <g, d>2 |
  a,4. g,8 a,4 g,4 |
  e,2. d4 |
  a,4. g,8 a,2 |
  a,8 g,8 <a, d>8 <f, a, d>8 <g, d>2 |
  <e, a, c>2 <e, g, b,>2 |
  <f, a, c>1 |
  % Measure 9
  <f, bes,>2 <g, c>2 |
  a,2 <a, d>8 r8 r8 c16 c16 |
  c8. r16 <f, c>8 r8 <f, c>8 r8 <f, c>8 r8 |
  <f, c>8 r8 <f, c>8 r8 <f, c>8 r8 <f, c>8 r8 |
  <f, c>8 r8 r2. |
  r2 f,8 r8 f,8 r8 |
  R1 |
  r4 e,8 r8 f,8 r8 f,8 r8 |
  % Measure 17
  r2 e,4 <e, d>4 |
  d2 f,4 f,4 |
  r2 e,4 e,4 |
  R1 |
  r32 a16. r8 a8 r8 a8 r8 g8 r8 |
  f2. d4 |
  c2. f8 d8 |
  <f, c f>4 f,4 <f, a,>4 <f, a,>4 |
  % Measure 25
  g,2 <g, c>4 <g, c g>4 |
  g,4 <e, a,>4 <d a>2 |
  d2 <e, a, d f>4 <e, a,>4 |
  <a, d>4 <a, d>4 <f, bes,>4 <f, bes, c>4 |
  <c g>2 e,4 <e, a,>4 |
  a1 |
  <a, d>4. <g, c>8 <a, d a>2 |
  r8 <g, c>8 <a, d>8 <f, c>8 <g, d>2 |
  % Measure 33
  <a, d>4. <g, c>8 <a, d>4 <g, c>4 |
  <e, a,>8 <e, a,>8~ <e, a,>4 a,2 |
  a,4. g,8 a,2 |
  a,8 g,8 a,8 <f, c>8 <g, d>2 |
  <e, a,>2 <e, b,>2 |
  f,2. r4 |
  <f, bes,>2 <g, c>2 |
  <a, d>8 <a, d>8 <a, d>16 <a, d>16 <a, d>16 <a, d>16 <a, d>32 <a, d>8 r16. r4 |
  % Measure 41
  a,2.~ a,8 <g, c>8 |
  <a, d>4 f,4 g,4 f,8 r8 |
  R1*3 |
  r4 f,4 g,4 f,8 r8 |
  g,2 a,2 |
  r2. a,8 a,8 |
  % Measure 49
  R1 |
  r4 f,4 g,4 f,8 r8 |
  r4. <a, a>8 <g, g>4. <f, f>8 |
  <a, a>2 <g, c>4 <a, a>8 c8 |
  <a, d>4. r8 r2 |
  r4 f,4 g,4 f,8 r8 |
  g,2 a,2 |
  R1 |
  % Measure 57
  f,8 r8 f,4 f,8 r8 f,8 r8 |
  f,8 r8 f2 f,8 d8 |
  c2 c2 |
  f4 f16 g16 a16 r16 a2 |
  g2 g8 g16 a16 c8 d16 f16 |
  d4 f4 <d a>2 |
  d2~ d32 d8.~ d32~ d4 |
  d4. e8 f8 f16 g16 a16 c16 r8 |
  % Measure 65
  g2 g4~ g32 r8. d32~ |
  d2 d8. f16 g16 a16 r8 |
  a,8 a,8 a,8 a,8 a,8 a,8 g,4 |
  r2. a16 r16 a16 g16 |
  a8. g16 f4. d8 f8 d8 |
  c4 f16 g16 a16 r16 a,2 |
  g,4 g,8 r8 g,4 g,4 |
  g,4 r4 a2 |
  % Measure 73
  r8 a16 r16 a16 g16 f16 g16 f4 d8. c16 |
  d4 <a, d>8 r8 f8 <c f>16 <d g>16 <bes, f>8 a16 r16 |
  g2 g,2 |
  r4 a2. |
  <a, d>4. g,8 <a, a>2 |
  r8 g,8 <a, a>8 <c f>8 <g, d g>2 |
  a,4. f8 d4. r8 |
  a,2. r4 |
  % Measure 81
  a,4. g,8 a,2 |
  r8 g,8 <a, f>8 <c a>8 <g, d g>2 |
  <a, c e>2 <g, b, e g b>2 |
  <a, c f a>2 f4. r8 |
  <bes,, f, bes,>2 <c, g, c>2 |
  <d, f, a,>2 <d, f, a, d a d'>8 r8 r4 |
}

hornsTwo = \fixed c' {
  % Measure 1
  s1*3 |
  a,8 a,16 a,16 g,8 g,8 d8 d16 d16 s4 |
  s8 d16 d16 d4 s8 d16 d16 d4 |
  s8 d16 d16 s2. |
  s1*3 |
  d8 d16 d16 d16 d16 d16 d16 s2 |
  s1*6 |
  % Measure 17
  s2. s8 c8 |
  s2 d8 f8 a8 s8 |
  s2. s8 g8 |
  s1*3 |
  s2 s8 d8 s4 |
  s4 f16 g16 a16 s16 s2 |
  % Measure 25
  s2 s8 g16 a16 s4 |
  s2 <f, bes,>4 <f, bes,>4 |
  <g, a>4 g,4 s4 d8. c16 |
  s4. e8 f8 <c f>8 f8 f8 |
  g,4 g,4 <g, a, g>8 a,8 g16 g16 <f a>16 f16 |
  d4 <a, d>8 s8 <a, d>8 s8 <a, d>8 s8 |
  s1*3 |
  s2 d8 d8 d8 s8 |
  s1*3 |
  c2 c4 s4 |
  s1*2 |
  % Measure 41
  d8 d8 s4 d4. s8 |
  s1*16 |
  s4 f,8 s8 f,8 s8 <c a>16 d16 a16 g16 |
  a8. g16 f4 s2 |
  s2 f,8 s8 f,8 s8 |
  s2. g16 f16 s8 |
  g,8 s8 e,8 s8 f,8 s8 f,8 s8 |
  s16. a16. s32 a32~ a32 g16 f16 g16 f32~ f32 f8.~ f32~ f8 f16 s16 |
  s1*6 |
  s2. bes,8 s8 |
  s1*3 |
  s2. a16 g16 s8 |
  g,4 <g, d>8 s8 <a, g>4 <a, g>8 a16 g16 |
  s4 a,8 s8 s2 |
  s1 |
  s8 f16 g16 s2. |
  d8 d16 d16 d8 s8 a,4 g,4 |
  a8 a16 a16 g8 g8~ g8 s8 s4 |
  % Measure 81
  s1 |
  s8 f16 f16 s2. |
  s1*2 |
  f8 <d f>16 <d f>16 <d f>8 s8 s8 <d g>16 <d g>16 <d g>8 s8 |
  <d a>8 <d a>16 <d a>16 <d a>16 <d a>16 <d a>16 <d a>16 s2 |
}

hornsThree = \fixed c' {
  % Measure 1
  s1*26 |
  s4 a8 g8 s2 |
  s1 |
  s2 s8 g16 a16 s4 |
  a,8 s8 s2. |
  s1*28 |
  f,8 s8 f,8 s8 s2 |
  s1*3 |
  s2 s32 e,8 s16. s4 |
  s1*23 |
}

trombonesOne = \fixed c' {
  % Measure 1
  d,4 d,8 c,8 d,2 |
  r8 c,8 d,8 r8 r2 |
  d,4. c,8 d,4 c,4 |
  a,,2. r4 |
  d,4. c,8 d,2 |
  d,8 c,8 d,8 r8 r2 |
  a,,2 <e,, b,,>2 |
  <f,, c,>1 |
  % Measure 9
  bes,,2 c,2 |
  d,2 d,8 r8 r4 |
  r4 c,8 r8 c,8 r8 c,8 r8 |
  c,8 r8 c,8 r8 c,8 r8 c,8 r8 |
  c,8 r8 <f,, c,>8 r8 <f,, c,>8 r8 <f,, c,>8 r8 |
  <f,, c,>8 r8 <f,, c,>8 r8 bes,,8 r8 bes,,8 r8 |
  <g,, d,>8 r8 <g,, d,>8 r8 <g,, c,>8 r8 <g,, c,>8 r8 |
  <g,, c,>8 r8 a,,8 r8 bes,,8 r8 bes,,8 r8 |
  % Measure 17
  <g,, d,>8 r8 <g,, d,>4 a,,4 a,,4 |
  <a,, d,>4 <a,, d,>4 bes,,4 bes,,4 |
  <g,, d,>4 <g,, d,>4 a,,4 a,,4 |
  <d,, a,,>4 <d,, a,,>4 r2 |
  r32 <f,, c,>8.~ <f,, c,>32 <f,, c,>4 <f,, c,>4 <f,, c,>4 |
  <f,, c, f,>4 <f,, c,>4 <f,, c,>4 <f,, c,>4 |
  <f,, c,>4 <f,, c,>4 <f,, c,>4 <f,, c,>4 |
  <f,, c, f,>4 <f,, c, f,>4 bes,,4 bes,,4 |
  % Measure 25
  <g,, d,>4 <g,, d,>4 <g,, c,>4 <g,, c,>4 |
  <g,, d,>4 <a,, f,>4 <d, f,>2 |
  f,2 <d, f,>2 |
  d,4 d,4 f,2 |
  <g,, d,>4 <g,, d,>4 a,,4 a,,4 |
  d,8 r8 d,8 r8 d,8 r8 d,8 r8 |
  d,4. c,8 d,2 |
  r8 c,8 d,8 r8 r2 |
  % Measure 33
  d,4. c,8 d,4 c,4 |
  a,,8 a,,8~ a,,4 <a,, d,>2 |
  d,4. c,8 d,2 |
  d,8 c,8 d,8 r8 <g,, d,>2 |
  a,,2 <e,, b,,>2 |
  <f,, c,>2. r4 |
  bes,,2 c,2 |
  d,2~ d,32 d,8 r16. r4 |
  % Measure 41
  d,2.~ d,8 c,8 |
  d,4 <f,, c,>4 <g,, d,>4 <f,, c,>8 <c,, c,>8 |
  <d,, d,>1 |
  <d,, d,>2 <c,, c,>4 <a,,, a,,>8 <c,, c,>8 |
  <d,, d,>4. r8 r4. <c,, c,>8 |
  <d,, d,>4 f,,4 g,,4 f,,8 c,8 |
  g,,2 a,,2 |
  <d,, d,>1 |
  % Measure 49
  <d,, d,>2 r4. <c,, c,>8 |
  <d,, d,>4 f,,4 g,,4 f,,8 <c,, c,>8 |
  <d,, d,>4. r8 r2 |
  <d,, d,>2 c,4 a,,8 c,8 |
  d,4. r8 r4. c,8 |
  d,4 r2 r8 c,8 |
  R1 |
  d,1 |
  % Measure 57
  <f,, c,>8 r8 <f,, c,>4 <f,, c,>8 r8 <f,, c,>8 r8 |
  <f,, c,>8 r8 <f,, c,>8 r8 <f,, c,>8 r8 <f,, c,>8 r8 |
  <f,, c,>8 r8 <f,, c,>8 r8 <f,, c,>8 r8 <f,, c,>8 r8 |
  <f,, c,>8 r8 <f,, c,>8 r8 <bes,, f,>8 r8 <bes,, f,>8 r8 |
  <g,, d,>8 r8 <g,, d,>8 r8 <g,, c,>8 r8 <g,, c,>8 r8 |
  <c,, g,, c,>8 r8 <a,, e,>8 r8 <bes,, f,>8 r8 <bes,, f,>8 r8 |
  <g,, d,>8~ <g,, d,>32 r16. r32 <g,, d,>8 r16. r32 <a,, e,>8 r16. <a,, e,>8 r8 |
  <d,, a,, d,>8 r8 <d,, a,, d,>8 r8 <bes,, f,>8 r8 <bes,, f,>8 r8 |
  % Measure 65
  <g,, d,>8 r8 <g,, d,>8 r8 <a,, e,>8 r8 <a,, e,>32 r8. <d,, a,,>32~ |
  <d,, a,,>16. r8 r32 <d,, a,,>8 r8 <d,, a,,>8 r8 c,4 |
  <f,, c,>8 r8 <f,, c,>8 r8 <f,, c,>8 r8 <f,, c,>8 r8 |
  <f,, c, f,>8 f,8 <f,, c, f,>8 f,8 <f,, c, f,>8 f,8 <f,, c, d,>16 <f,, c,>16 d,16 d,16 |
  <f,, c,>8 c,8 <f,, c,>8 c,8 <f,, c,>8 c,8 <f,, c, d,>8 d,8 |
  <f,, c, f,>4 <c, f,>4 <bes,, f,>8 r8 <bes,, f,>8 r8 |
  <g,, d,>8 r8 <g,, d,>8 r8 <g,, c,>4 <g,, c,>4 |
  <g,, c,>4 f,4 d,2 |
  % Measure 73
  <g,, d,>4 <g,, d,>8 r8 <a,, e,>8 r8 f,4 |
  <d,, d,>4 <d,, a,, d,>8 e,8 <bes,, f,>4 <bes,, f,>8 f,8 |
  g,,4 <g,, d,>8 r8 <a,, e,>4 <a,, e,>8 f,8 |
  <d,, d,>4 <d,, a,, d,>8 r8 <d,, d,>4 <d,, d,>4 |
  <d,, d,>4. <c,, c,>8 <d,, d,>2 |
  <d,, d,>16 <d,, d,>16 <c,, c,>8 <d,, d,>8 <f,, f,>8 g,,2 |
  <d,, d,>4. <c,, c,>8 <d,, d,>4 <c,, c,>4 |
  <a,,, a,,>2. r4 |
  % Measure 81
  <d,, d,>4. <c,, c,>8 <d,, d,>2 |
  r8 <c,, c,>8 <d,, d,>8 <f,, f,>8 g,,2 |
  a,,2 <e,, e,>2 |
  <f,, f,>2 <f,, f,>4. r8 |
  <bes,,, bes,, f, bes,>2 <c,, c, g, c>2 |
  <d,, d, f, a,>2 <d,, d, f, a,>8 r8 r4 |
}

trombonesTwo = \fixed c' {
  % Measure 1
  s1*3 |
  s2 d,8 d,16 d,16 s4 |
  s1*12 |
  % Measure 17
  s2. e,8 s8 |
  s2 f,8 s8 f,8 s8 |
  s2 e,8 s8 e,8 s8 |
  s1 |
  s32 f,16. s8 f,8 s8 f,8 s8 f,8 s8 |
  s4 f,8 s8 f,8 s8 f,8 s8 |
  f,8 s8 f,8 s8 f,8 s8 s4 |
  s1*2 |
  s2 bes,,4 bes,,4 |
  <g,, d,>4 <g,, d,>4 a,,4 a,,4 |
  s4. e,8 bes,,4 bes,,4 |
  s1*43 |
  s4 <a,, e,>8 s8 <bes,, f,>8 s8 <bes,, f,>8 s8 |
  % Measure 73
  s2. <a,, e,>8 s8 |
  s1*13 |
}

tubas = \fixed c' {
  % Measure 1
  d,,4 d,,8 c,,8 d,,2 |
  r8 c,,8 d,,8 f,,8 g,,2 |
  d,,4. c,,8 d,,4 c,,4 |
  a,,,2. r4 |
  d,,4. c,,8 d,,2 |
  d,,8 c,,8 d,,8 f,,8 g,,2 |
  <a,,, a,,>2 e,,2 |
  f,,1 |
  % Measure 9
  bes,,,2 c,,2 |
  d,,2 d,,8 r8 r4 |
  f,,4 f,,4 f,,4 f,,4 |
  f,,4 f,,4 f,,4 f,,4 |
  f,,4 f,,4 f,,4 f,,4 |
  f,,4 f,,4 bes,,,4 bes,,,4 |
  g,,,4 g,,,8 r8 g,,,8 r8 g,,,8 r8 |
  g,,,8 r8 a,,,8 r8 bes,,,8 r8 bes,,,8 r8 |
  % Measure 17
  g,,,8 r8 g,,,4 a,,,4 a,,,4 |
  d,,4 d,,4 bes,,,4 bes,,,4 |
  g,,,4 g,,,4 a,,,4 a,,,4 |
  d,,4 d,,4 r2 |
  r32 f,,,8.~ f,,,32 f,,,4 f,,,4 f,,,4 |
  f,,,4 f,,,4 f,,,4 f,,,4 |
  f,,,4 f,,,4 f,,,4 f,,,4 |
  f,,,4 f,,,4 bes,,,4 bes,,,4 |
  % Measure 25
  g,,,4 g,,,4 g,,,4 g,,,4 |
  g,,,4 a,,,4 bes,,,4 bes,,,4 |
  g,,,4 g,,,4 a,,,4 a,,,4 |
  d,,4 d,,4 bes,,,4 bes,,,4 |
  g,,,4 g,,,4 a,,,4 a,,,4 |
  d,,8 r8 d,,8 r8 d,,8 r8 d,,8 r8 |
  d,,4. c,,8 d,,2 |
  r8 c,,8 d,,8 f,,8 g,,2 |
  % Measure 33
  d,,4. c,,8 d,,4 c,,4 |
  a,,,8 a,,,8~ a,,,4 a,,,2 |
  d,,4. c,,8 d,,2 |
  d,,8 c,,8 d,,8 f,,8 <g,,, g,,>2 |
  <a,,, a,,>2 <e,,, e,,>2 |
  <f,,, f,,>2. r4 |
  <bes,,, bes,,>2 <c,, c,>2 |
  d,,4 d,,4 d,,32 d,,8 r16. r4 |
  % Measure 41
  d,,2.~ d,,8 c,,8 |
  d,,4 f,,,4 g,,,4 f,,,8 c,,8 |
  d,,1 |
  d,,2 c,,4 a,,,8 c,,8 |
  d,,4. r8 r4. c,,8 |
  d,,4 f,,,4 g,,,4 f,,,8 c,,8 |
  g,,2 a,,2 |
  d,,1 |
  % Measure 49
  d,,2 r4. c,,8 |
  d,,4 f,,,4 g,,,4 f,,,8 c,,8 |
  d,,4. r8 r2 |
  d,,2 c,,4 a,,,8 c,,8 |
  d,,4. r8 r4. c,,8 |
  d,,4 f,,4 g,,4 f,,8 c,,8 |
  g,,2 a,,2 |
  d,,1 |
  % Measure 57
  f,,,8 r8 f,,,4 f,,,8 r8 r4 |
  f,,,8 r8 r2. |
  f,,,8 r8 r4 f,,,8 r8 r4 |
  f,,,8 r8 r4 bes,,,8 r8 r4 |
  g,,,8 r8 r4 g,,,8 r8 r4 |
  c,,8 r8 r4 bes,,,8 r8 r4 |
  g,,,8~ g,,,32 r16. r4 r32 a,,,8 r16. r4 |
  R1*21 |
  bes,,,2 c,,2 |
  d,,2 d,,8 r8 r4 |
}

clarinetsOne = \fixed c' {
  % Measure 1
  R1*17 |
  r2. r8 d'8 |
  d'2 r8 c'8 c'8 r8 |
  d'8 c'8 d'4 r2 |
  r32 c'16. r8 c'8 r8 c'8 r8 c'8 r8 |
  c'2. r4 |
  R1 |
  r4. r16 c'16 f'4. d'8 |
  % Measure 25
  g'2 r8 g'16 a'16 g'4 |
  d'4 c'4 r2 |
  r2. d'8. c'16 |
  d'2 r2 |
  d'2 d'8 d'16 e'16 d'16 c'16 r16 c'16 |
  d'1 |
  d'8 d'8 d'8 c'8 r2 |
  R1*17 |
  % Measure 49
  d'8 c'16 d'16 f'8 g'8 d'4. c'8 |
  d'4 f'4 g'4 f'8 c'8 |
  d'8 c'16 d'16 c'8 r8 r2 |
  r2 c'4 r8 c'8 |
  d'8 c'16 d'16 f'8 g'8 d'4. c'8 |
  d'4 f'4 g'4 f'8 c'8 |
  g'2 a'2 |
  d'1 |
  % Measure 57
  f'16 d'8 d'16 f'4. d'8 f'8 d'8 |
  f'8. d'16 c'2 r16 c'16 r8 |
  r2 r8 d'8 f'8 d'8 |
  c'4 f'16 g'16 a'16 <c' c''>16 f'4. <d' d''>8 |
  g'2 g'8 g'16 a'16 g'16 f'16 d'16 f'16 |
  d'4 c'4 r2 |
  r16. a'16. <c' c''>32 a'32~ a'32 g'16 f'16 g'16 f'32~ f'32 f'8.~ f'32 d'8 r16 c'16 |
  d'2 r8 f'16 g'16 a'16 <c' c''>16 <d' d''>16 f'16 |
  % Measure 65
  g'2 r8 g'16 a'16 g'32 f'16 <d' d''>16 <c' c''>16 <d' d''>32~ |
  <d' d''>2 <d' d''>8. f'16 g'16 a'16 <c' c''>16 f'16 |
  f'8 <d' d''>8 f'4 f'8 <d' d''>8 f'4 |
  f'8. <d' d''>16 <c' c''>4. r8 a'16 <c' c''>16 a'16 g'16 |
  a'8. g'16 f'4. d'8 f'8 d'8 |
  c'4 r8. c'16 f'4. d'8 |
  g'2 r8 g'16 a'16 g'16 f'16 d'16 f'16 |
  d'4 c'4 r2 |
  % Measure 73
  r8. c'16 r2. |
  r2. r16 c'16 d'16 <c' f'>16 |
  <d' g'>2 r8 <d' g'>16 <f' a'>16 <d' g'>16 <d' f'>16 d'16 c'16 |
  d'2 d'2 |
  d'8 d'8 d'8 c'8 r2 |
  r8 f'16 g'16 a'8 f'8 g'2 |
  d'8 <d' d''>16 <d' d''>16 <d' d''>8 f'8 <d' d''>4. r8 |
  a'8 a'16 a'16 <c' g'>8 <c' g'>8~ <c' g'>8 <d' a' d''>16 <d' a' d''>16 <d' a' d''>8 r8 |
  % Measure 81
  r8 <d' a' d''>16 <d' a' d''>16 <d' a' d''>8 r8 r8 <d' a' d''>16 <d' a' d''>16 <d' a' d''>8 r8 |
  r8 <d' f'>16 <d' f'>16 <d' f'>8 <d' a'>8 <d' g'>2 |
  <c' e' e''>2 b'2 |
  <c' c''>2 c'4. r8 |
  r8 <f d' f'>16 <f d' f'>16 <f d' f'>8 r8 r8 <g d' g'>16 <g d' g'>16 <g d' g'>8 r8 |
  <d d'>8 <d d'>16 <d d'>16 <d d'>16 <d d'>16 <d d'>16 <d d'>16 <d' d''>8 r8 r4 |
}

clarinetsTwo = \fixed c' {
  % Measure 1
  s1*75 |
  s4. f'8 s2 |
  s1*10 |
}

oboes = \fixed c' {
  % Measure 1
  R1*84 |
  r8 <d' f'>16 <d' f'>16 <d' f'>8 r8 r8 <d' g'>16 <d' g'>16 <d' g'>8 r8 |
  <a d'>8 <a d'>16 <a d'>16 <a d'>16 <a d'>16 <a d'>16 <a d'>16 <d' d''>8 r8 r4 |
}

piccolos = \fixed c' {
  % Measure 1
  R1*84 |
  r8 <f' f''>16 <f' f''>16 <f' f''>8 r8 r8 <g' g''>16 <g' g''>16 <g' g''>8 r8 |
  <d' d''>8 <d' d''>16 <d' d''>16 <d' d''>16 <d' d''>16 <d' d''>16 <d' d''>16 <d'' d'''>8 r8 r4 |
}

percussionOne = \drummode {
  % Measure 1
  <bassdrum acousticsnare crashcymbalb>16 r16 acousticsnare16 acousticsnare16 r8 acousticsnare16 acousticsnare16 <bassdrum acousticsnare>16 r8. r4 |
  <bassdrum acousticsnare>16 acousticsnare16 acousticsnare16 r16 r8 acousticsnare16 r16 <bassdrum acousticsnare>16 r8. r4 |
  <marchsticks bassdrum acousticsnare>16 r8. r8 <bassdrum acousticsnare>16 <bassdrum acousticsnare>16 <bassdrum acousticsnare>16 r8. r4 |
  <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 <bassdrum acousticsnare>16 r16 acousticsnare16 r16 <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r8. |
  <acousticbassdrum acousticsnare crashcymbalb>16 r8. r8 acousticsnare16 acousticsnare16 <acousticbassdrum acousticsnare>16 r8. r4 |
  <acousticbassdrum acousticsnare>16 acousticsnare16 acousticsnare16 r16 r8 acousticsnare16 r16 <acousticbassdrum acousticsnare>16 r8. r4 |
  <acousticbassdrum acousticsnare crashcymbalb>16 r8. <acousticsnare crashcymbalb>16 r16 acousticsnare16 r16 <acousticbassdrum acousticsnare crashcymbalb>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r16 acousticsnare16 acousticsnare16 |
  <acousticbassdrum acousticsnare crashcymbalb>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r16 acousticsnare16 r16 <acousticbassdrum acousticsnare crashcymbalb>16 r8. r4 |
  % Measure 9
  <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r8. <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r8. |
  <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 <bassdrum acousticsnare crashcymbalb>16 r8. r4 |
  marchtimpani16 r8. r2. |
  R1 |
  r2 bassdrum16 r8. r4 |
  bassdrum16 r8. r4 bassdrum16 r8. r4 |
  bassdrum16 r8. r4 <bassdrum sidestick>16 r8. r4 |
  <bassdrum sidestick>16 r8. r4 <bassdrum sidestick>16 r8. r4 |
  % Measure 17
  <bassdrum sidestick>16 r8. r4 bassdrum16 r8. acousticsnare16 r8. |
  bassdrum16 r8. acousticsnare16 r8. bassdrum16 r8. acousticsnare16 r8. |
  bassdrum16 r8. acousticsnare16 r8. <bassdrum sidestick>16 r8. <sidestick acousticsnare>16 r8. |
  <bassdrum sidestick>16 r8. <sidestick acousticsnare>16 r8. <bassdrum sidestick>16 r8. r4 |
  r32 <bassdrum sidestick>16 r8 r32 <sidestick acousticsnare>16 r8. <bassdrum sidestick>16 r8. <sidestick acousticsnare>16 r8. |
  <bassdrum sidestick acousticsnare>16 r8. <sidestick acousticsnare>16 r8. <bassdrum sidestick acousticsnare>16 r8. <sidestick acousticsnare>16 acousticsnare16 acousticsnare16 acousticsnare16 |
  <bassdrum sidestick acousticsnare>16 r8. <sidestick acousticsnare>16 r8. <bassdrum sidestick acousticsnare>16 r8. <sidestick acousticsnare>16 r16 sidestick16 r16 |
  <acousticbassdrum sidestick acousticsnare>16 r16 sidestick16 r16 <sidestick acousticsnare>16 acousticsnare16 <sidestick acousticsnare>16 acousticsnare16 <acousticbassdrum sidestick acousticsnare>16 r16 sidestick16 r16 <sidestick acousticsnare>16 r16 sidestick16 r16 |
  % Measure 25
  <acousticbassdrum sidestick acousticsnare>16 r16 sidestick16 r16 <sidestick acousticsnare>16 r16 sidestick16 r16 <acousticbassdrum sidestick acousticsnare>16 r16 <sidestick acousticsnare>16 acousticsnare32 acousticsnare32 <sidestick acousticsnare>16 r8. |
  <bassdrum acousticsnare electricsnare>16 r8. <bassdrum acousticsnare electricsnare>16 r8. <bassdrum acousticsnare electricsnare>16 r8. <bassdrum acousticsnare electricsnare>16 r8. |
  <bassdrum acousticsnare electricsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r16 acousticsnare16 acousticsnare16 <bassdrum acousticsnare electricsnare>16 r8. <acousticsnare electricsnare>16 r8. |
  <acousticbassdrum acousticsnare>16 r8. acousticsnare16 r8. <acousticbassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r16 acousticsnare16 acousticsnare16 |
  <acousticbassdrum acousticsnare>16 r16 sidestick16 r16 <sidestick acousticsnare>16 r16 sidestick16 r16 <acousticbassdrum sidestick acousticsnare>16 r16 sidestick16 r16 <sidestick acousticsnare>16 r16 sidestick16 r16 |
  <bassdrum acousticsnare>16 r8. <bassdrum acousticsnare>16 r8. <bassdrum acousticsnare>16 r8 acousticsnare16 <bassdrum acousticsnare>16 r16 acousticsnare32 acousticsnare32 acousticsnare32 acousticsnare32 |
  <bassdrum acousticsnare crashcymbalb>16 r8. r8 acousticsnare16 acousticsnare16 <bassdrum acousticsnare>16 r8. r4 |
  <bassdrum acousticsnare>16 acousticsnare16 acousticsnare16 r16 r8 acousticsnare16 r16 <marchsticks sidestick acousticsnare electricsnare marchtimpani>16 r16 marchsticks16 r16 marchsticks16 r16 marchsticks16 r16 |
  % Measure 33
  <marchsticks acousticbassdrum sidestick acousticsnare electricsnare crashcymbalb>16 r16 marchsticks16 r16 marchsticks16 r16 <marchsticks acousticsnare>16 acousticsnare16 <marchsticks acousticbassdrum sidestick acousticsnare electricsnare crashcymbalb>16 r16 marchsticks16 r16 marchsticks16 r16 marchsticks16 r16 |
  <marchsticks acousticbassdrum acousticsnare electricsnare crashcymbalb>16 r16 <marchsticks acousticsnare>16 acousticsnare16 acousticsnare16 r16 acousticsnare16 r16 <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r8. |
  <bassdrum acousticsnare crashcymbalb>16 r8. r8 acousticsnare16 acousticsnare16 <bassdrum acousticsnare>16 r8. r4 |
  <bassdrum acousticsnare>16 acousticsnare16 <bassdrum acousticsnare>16 r16 r8 acousticsnare16 r16 <bassdrum acousticsnare crashcymbalb>16 r8. r4 |
  <bassdrum acousticsnare crashcymbalb>16 r8. <acousticsnare crashcymbalb>16 r8. <bassdrum acousticsnare crashcymbalb>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r16 acousticsnare16 acousticsnare16 |
  <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 r8 acousticsnare16 r16 <bassdrum acousticsnare crashcymbalb>16 r8. r4 |
  <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r8. <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r8. |
  <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 <bassdrum acousticsnare>32 <bassdrum acousticsnare crashcymbalb>16 r8 r32 r4 |
  % Measure 41
  <bassdrum acousticsnare crashcymbalb>16 r8. r2. |
  R1 |
  <bassdrum crashcymbalb>16 r16 marchsticks16 r16 marchsticks16 r16 marchsticks16 r16 marchsticks16 r16 <marchsticks acousticsnare>16 r16 marchsticks16 r16 <marchsticks acousticsnare>16 r16 |
  <marchsticks bassdrum>16 r16 <marchsticks acousticsnare>16 r16 marchsticks16 r16 marchsticks16 r16 <marchsticks acousticsnare>16 r16 <marchsticks acousticsnare>16 r16 r8 acousticsnare16 r16 |
  <bassdrum acousticsnare crashcymbalb>16 r8. sidestick16 r16 sidestick16 r16 sidestick16 r8. sidestick16 r16 acousticsnare16 r16 |
  <bassdrum sidestick acousticsnare>16 r16 acousticsnare16 r16 sidestick16 r8. <sidestick acousticsnare>16 r16 acousticsnare16 r16 sidestick16 acousticsnare16 acousticsnare16 r16 |
  bassdrum16 r16 <acousticsnare crashcymbalb>16 r16 r4 acousticsnare16 r16 <acousticsnare crashcymbalb>16 r16 r4 |
  <bassdrum acousticsnare>16 r8. r8 acousticsnare16 r16 acousticsnare16 r8. r4 |
  % Measure 49
  <bassdrum sidestick acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 acousticsnare16 acousticsnare16 r16 acousticsnare16 r16 acousticsnare16 r16 acousticsnare16 r8. |
  acousticsnare16 r16 acousticsnare16 acousticsnare16 acousticsnare16 acousticsnare16 acousticsnare16 r16 r4 acousticsnare16 r8. |
  acousticsnare16 r16 acousticsnare16 acousticsnare16 acousticsnare16 acousticsnare16 acousticsnare16 r16 r8 acousticsnare16 r16 acousticsnare16 r8. |
  acousticsnare16 r16 acousticsnare16 acousticsnare16 acousticsnare16 acousticsnare16 acousticsnare16 r16 r8 acousticsnare16 acousticsnare16 acousticsnare16 r8. |
  <bassdrum acousticsnare>16 r8. r8 acousticsnare16 r16 r8 acousticsnare16 r16 acousticsnare16 r8. |
  acousticsnare16 r16 acousticsnare16 r16 r8 acousticsnare16 r16 acousticsnare16 r8. acousticsnare16 r8. |
  acousticsnare16 r8. r8 acousticsnare16 r16 r8 acousticsnare16 r16 acousticsnare16 r8. |
  <bassdrum acousticsnare crashcymbalb>16 r16 acousticsnare16 r16 r4 acousticsnare16 r16 acousticsnare16 r16 acousticsnare16 r16 acousticsnare16 r16 |
  % Measure 57
  <bassdrum acousticsnare>16 r8. r8. sidestick16 bassdrum16 r8. sidestick16 r8. |
  <bassdrum sidestick>16 r8. r8 sidestick16 sidestick16 <bassdrum sidestick>16 r8. r4 |
  <bassdrum sidestick>16 r8. r4 bassdrum16 r8. r4 |
  bassdrum16 r8. r4 bassdrum16 r8. r4 |
  bassdrum16 r8. r4 bassdrum16 r8. r4 |
  bassdrum16 r8. r4 bassdrum16 r8. r4 |
  bassdrum16 r8. r4 r32 bassdrum16 r8 r32 r4 |
  bassdrum16 r8. r4 bassdrum16 r8. r4 |
  % Measure 65
  bassdrum16 r8. r4 bassdrum16 r8. r8. r32 bassdrum32~ |
  bassdrum32 r8. r32 r4 bassdrum16 r8. r4 |
  <marchsticks bassdrum acousticsnare>16 r8. <marchsticks acousticsnare>16 r8. <marchsticks bassdrum acousticsnare>16 r8. <marchsticks acousticsnare>16 r8. |
  <acousticbassdrum acousticsnare tambourine>16 r8. <acousticsnare tambourine>16 r8. <acousticbassdrum acousticsnare tambourine>16 r8. <acousticsnare tambourine>16 acousticsnare16 acousticsnare16 acousticsnare16 |
  <acousticbassdrum acousticsnare tambourine>16 r8. <acousticsnare tambourine>16 r8. <acousticbassdrum acousticsnare tambourine>16 r8. <acousticsnare tambourine>16 r8. |
  <bassdrum acousticsnare electricsnare>16 r8. <acousticsnare electricsnare>16 <acousticsnare electricsnare>16 <acousticsnare electricsnare>16 <acousticsnare electricsnare>16 <bassdrum acousticsnare electricsnare>16 r8. <acousticsnare electricsnare>16 r8. |
  <bassdrum acousticsnare electricsnare>16 r8. <acousticsnare electricsnare>16 r8. <bassdrum acousticsnare electricsnare>16 r16 <acousticsnare electricsnare>16 <acousticsnare electricsnare>16 <acousticsnare electricsnare>16 r16 <acousticsnare electricsnare>16 <acousticsnare electricsnare>16 |
  <bassdrum acousticsnare electricsnare>16 r8. <acousticsnare electricsnare>16 r8. <acousticbassdrum acousticsnare electricsnare>16 r8. <acousticsnare electricsnare>16 r8. |
  % Measure 73
  <acousticbassdrum acousticsnare electricsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r16 acousticsnare16 acousticsnare16 <acousticbassdrum acousticsnare electricsnare>16 r8. <acousticsnare electricsnare>16 r8. |
  <acousticbassdrum acousticsnare electricsnare>16 r8. acousticsnare16 r8. <acousticbassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r16 acousticsnare16 acousticsnare16 |
  <acousticbassdrum acousticsnare>16 r8. acousticsnare16 r8. <acousticbassdrum acousticsnare>16 r8. acousticsnare16 r8. |
  <acousticbassdrum acousticsnare>16 r8. acousticsnare16 r8. acousticsnare16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r16 acousticsnare32 acousticsnare32 acousticsnare32 acousticsnare32 |
  <acousticbassdrum splashcymbal crashcymbalb>16 acousticsnare32 acousticsnare16 r16. r8 acousticsnare16 acousticsnare16 <acousticbassdrum acousticsnare splashcymbal>16 r8. r4 |
  <acousticbassdrum acousticsnare>16 acousticsnare16 acousticsnare16 r16 r8 acousticsnare16 r16 <bassdrum acousticsnare electricsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r16 electricsnare16 <acousticsnare electricsnare>32 <acousticsnare electricsnare>32 |
  <bassdrum acousticsnare electricsnare>16 r8. r8 electricsnare16 electricsnare16 <bassdrum electricsnare>16 r8. r4 |
  <bassdrum electricsnare>16 r16 electricsnare16 electricsnare16 <bassdrum electricsnare crashcymbalb>16 r8. r8 acousticsnare16 acousticsnare16 <acousticsnare splashcymbal crashcymbalb>16 r8. |
  % Measure 81
  <bassdrum acousticsnare splashcymbal crashcymbalb>16 r8. r8 acousticsnare16 acousticsnare16 <bassdrum acousticsnare>16 r8. r4 |
  <bassdrum acousticsnare>16 acousticsnare16 acousticsnare16 r16 r8 acousticsnare16 r16 <bassdrum acousticsnare>16 r8. r4 |
  <bassdrum acousticsnare electricsnare>16 r8. <acousticsnare electricsnare>16 r8. <bassdrum acousticsnare electricsnare>16 r16 <acousticsnare electricsnare>16 <acousticsnare electricsnare>16 <acousticsnare electricsnare>16 r16 <acousticsnare electricsnare>16 <acousticsnare electricsnare>16 |
  <bassdrum acousticsnare electricsnare>16 r16 <acousticsnare electricsnare>16 r16 r8 <acousticsnare electricsnare>16 r16 <bassdrum acousticsnare electricsnare>16 r8. r4 |
  <marchsticks bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r8. <marchsticks bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 r8. |
  <marchsticks bassdrum>16 r16 acousticsnare16 acousticsnare16 <bassdrum acousticsnare>16 r16 acousticsnare16 acousticsnare16 <marchsticks bassdrum acousticsnare>16 r8. r4 |
}

percussionTwo = \drummode {
  % Measure 1
  s1*76 |
  acousticsnare32 acousticsnare32 s8. s2. |
  s2. s8 acousticsnare32 acousticsnare32 s16 |
  s1*8 |
}

% Playback of the ceremonial arrangement.
trumpetsPlaybackOne = \fixed c' {
  s1*881/1920 d'1*461/1920-\midiVelocity 88 s1*1/80 d'1*37/320-\midiVelocity 88 s1*1/96 c'1*37/320-\midiVelocity 81
  s1*1/96 a1*31/64-\midiVelocity 88
  s1*133/960 f1*37/640-\midiVelocity 81 s1*1/192 g1*7/120-\midiVelocity 81 s1*1/192 a1*23/192-\midiVelocity 88
  s1*1/96 f1*37/320-\midiVelocity 81 s1*1/96 g1*457/960-\midiVelocity 88
  s1*133/960 <d' f'>1*223/1920-\midiVelocity 81 s1*1/96 <d' f'>1*37/320-\midiVelocity 88 s1*1/96 <f' a'>1*37/320-\midiVelocity 81
  s1*1/96 <d' f'>1*473/960-\midiVelocity 88
  s1*1/80 a1*37/320-\midiVelocity 88 s1*1/96 <a d'>1*13/240-\midiVelocity 81 s1*3/640 <a d'>1*7/120-\midiVelocity 81
  s1*1/192 <g c'>1*37/320-\midiVelocity 88 s1*1/96 <g c'>1*43/384-\midiVelocity 81
  s1*131/960 d'1*37/640-\midiVelocity 81 s1*1/192 d'1*21/320-\midiVelocity 81 s1*11/1920 d'1*437/1920-\midiVelocity 88
  s1*133/960 a1*37/640-\midiVelocity 81 s1*1/192 a1*7/120-\midiVelocity 81 s1*1/192 a1*23/96-\midiVelocity 88
  s1*259/1920 a1*37/640-\midiVelocity 81 s1*1/192 a1*37/640-\midiVelocity 81 s1*1/192 a1*151/640-\midiVelocity 88
  s1*133/960 f1*7/120-\midiVelocity 81 s1*1/192 f1*13/240-\midiVelocity 81 s1*3/640 f1*37/320-\midiVelocity 88
  s1*131/960 g1*457/960-\midiVelocity 88
  s1*1/80 <e a e'>1*953/1920-\midiVelocity 88 s1*1/80 <e b>1*473/960-\midiVelocity 88
  s1*1/80 <f c'>1*1891/1920-\midiVelocity 88
  s1*133/960 <f bes d' f'>1*7/120-\midiVelocity 81 s1*1/192 <f bes d' f'>1*13/240-\midiVelocity 81 s1*3/640 <f bes d' f'>1*37/320-\midiVelocity 88
  s1*497/1920 <g c' e' g'>1*37/640-\midiVelocity 81 s1*1/192 <g c' e' g'>1*37/640-\midiVelocity 81 s1*1/192 <g c' e' g'>1*223/1920-\midiVelocity 88
  s1*127/960 <f a d'>1*37/320-\midiVelocity 88 s1*1/96 <a d'>1*7/120-\midiVelocity 81 s1*1/192 <a d'>1*37/640-\midiVelocity 81
  s1*1/192 <a d'>1*13/240-\midiVelocity 88 s1*3/640 <a d'>1*37/640-\midiVelocity 81 s1*1/192 <a d'>1*37/640-\midiVelocity 81
  s1*1/192 <a d'>1*37/640-\midiVelocity 81 s1*1/192 <a d'>1*9/80-\midiVelocity 88
  s1*617/1920 a1*13/240-\midiVelocity 81 s1*3/640 <a f'>1*31/160-\midiVelocity 88 s1*1/80 d'1*37/640-\midiVelocity 81
  s1*1/192 f'1*139/384-\midiVelocity 88
  s1*1/80 d'1*43/384-\midiVelocity 81 s1*19/1920 f'1*223/1920-\midiVelocity 88 s1*1/96 d'1*43/384-\midiVelocity 81
  s1*19/1920 f'1*17/96-\midiVelocity 88 s1*1/80 d'1*37/640-\midiVelocity 81 s1*1/192 c'1*151/640-\midiVelocity 88
  s1*1/80 c'1*113/480-\midiVelocity 88
  s1*1/80 a1*7/120-\midiVelocity 88 s1*1/192 c'1*37/640-\midiVelocity 81 s1*1/192 a1*37/640-\midiVelocity 81
  s1*1/192 g1*37/640-\midiVelocity 81 s1*1/192 a1*89/384-\midiVelocity 88 s1*1/80 f1*461/1920-\midiVelocity 88
  s1*1/80 f1*37/320-\midiVelocity 88
  s1*1/96 d'1*37/320-\midiVelocity 81 s1*1/96 f'1*9/80-\midiVelocity 88 s1*19/1920 d'1*37/320-\midiVelocity 81
  s1*1/96 c'1*461/1920-\midiVelocity 88 s1*1/80 f1*37/640-\midiVelocity 88 s1*1/192 g1*37/640-\midiVelocity 81
  s1*1/192 a1*37/640-\midiVelocity 81 s1*1/192 c'1*7/120-\midiVelocity 81 s1*1/192 f'1*139/384-\midiVelocity 88
  s1*1/80 d'1*37/320-\midiVelocity 81 s1*1/96 g'1*913/1920-\midiVelocity 88
  s1*89/640 g'1*37/640-\midiVelocity 81 s1*1/192 a'1*37/640-\midiVelocity 81 s1*1/192 g'1*37/640-\midiVelocity 88
  s1*1/192 f'1*7/120-\midiVelocity 81 s1*1/192 d'1*37/640-\midiVelocity 81 s1*1/192 f'1*37/640-\midiVelocity 81
  s1*1/192 d'1*461/1920-\midiVelocity 88 s1*1/80 c'1*461/1920-\midiVelocity 88 s1*1/80 a1*937/1920-\midiVelocity 88
  s1*259/1920 <a f'>1*37/640-\midiVelocity 81 s1*1/192 <c' g'>1*37/640-\midiVelocity 81 s1*1/192 <a f'>1*13/240-\midiVelocity 88
  s1*3/640 d'1*83/480-\midiVelocity 81 s1*1/80 f1*113/480-\midiVelocity 88
  s1*1/80 d'1*223/1920-\midiVelocity 88 s1*1/96 c'1*43/384-\midiVelocity 81 s1*19/1920 d'1*473/960-\midiVelocity 88
  s1*1/80 d'1*37/480-\midiVelocity 88
  s1*13/1920 <f f'>1*149/1920-\midiVelocity 81 s1*13/1920 <g g'>1*47/640-\midiVelocity 81 s1*1/160 <a a'>1*7/120-\midiVelocity 88
  s1*1/192 <c' c''>1*37/640-\midiVelocity 81 s1*1/192 d'1*37/640-\midiVelocity 81 s1*1/192 f'1*37/640-\midiVelocity 81
  s1*1/192 g'1*473/960-\midiVelocity 88
  s1*133/960 g'1*37/640-\midiVelocity 81 s1*1/192 a'1*7/120-\midiVelocity 81 s1*1/192 g'1*37/640-\midiVelocity 88
  s1*1/192 f'1*37/640-\midiVelocity 81 s1*1/192 d'1*37/640-\midiVelocity 81 s1*1/192 <c' c''>1*37/640-\midiVelocity 81
  s1*1/192 d'1*469/960-\midiVelocity 88
  s1*129/640 <f f'>1*7/120-\midiVelocity 81 s1*1/192 <g g'>1*37/640-\midiVelocity 88 s1*1/192 <a a'>1*37/640-\midiVelocity 81
  s1*1/192 <c' c''>1*37/640-\midiVelocity 81 s1*1/192 f'1*37/640-\midiVelocity 81 s1*1/192 f'1*83/480-\midiVelocity 88
  s1*1/80 d'1*13/240-\midiVelocity 81 s1*3/640 f'1*151/640-\midiVelocity 88 s1*1/80 f'1*193/1920-\midiVelocity 88
  s1*17/1920 d'1*37/320-\midiVelocity 81 s1*1/96 f'1*223/1920-\midiVelocity 88 s1*1/96 d'1*37/320-\midiVelocity 81
  s1*1/96 f'1*83/480-\midiVelocity 88 s1*1/80 d'1*37/640-\midiVelocity 81 s1*1/192 <c' c''>1*929/1920-\midiVelocity 88
  s1*1/80 <a a'>1*37/640-\midiVelocity 88 s1*1/192 <c' c''>1*7/120-\midiVelocity 81 s1*1/192 <a a'>1*37/640-\midiVelocity 81
  s1*1/192 <g g'>1*37/640-\midiVelocity 81 s1*1/192 <a a'>1*17/96-\midiVelocity 88 s1*1/80 <g g'>1*37/640-\midiVelocity 81
  s1*1/192 <f f'>1*139/384-\midiVelocity 88
  s1*1/80 d'1*37/320-\midiVelocity 81 s1*1/96 <f f'>1*223/1920-\midiVelocity 88 s1*1/96 d'1*37/320-\midiVelocity 81
  s1*1/96 <f c'>1*461/1920-\midiVelocity 88 s1*1/80 f1*37/640-\midiVelocity 88 s1*1/192 g1*37/640-\midiVelocity 81
  s1*1/192 a1*7/120-\midiVelocity 81 s1*1/192 c'1*37/640-\midiVelocity 81 s1*1/192 f'1*229/640-\midiVelocity 88
  s1*1/80 d'1*37/320-\midiVelocity 81 s1*1/96 g'1*31/64-\midiVelocity 88
  s1*133/960 g'1*37/640-\midiVelocity 81 s1*1/192 a'1*37/640-\midiVelocity 81 s1*1/192 g'1*97/1920-\midiVelocity 88
  s1*1/240 f'1*7/120-\midiVelocity 81 s1*1/192 d'1*37/640-\midiVelocity 81 s1*1/192 f'1*37/640-\midiVelocity 81
  s1*1/192 d'1*461/1920-\midiVelocity 88 s1*1/80 c'1*461/1920-\midiVelocity 88 s1*1/80 a1*929/1920-\midiVelocity 88
  s1*89/640 a1*37/640-\midiVelocity 81 s1*1/192 c'1*37/640-\midiVelocity 81 s1*1/192 a1*37/640-\midiVelocity 88
  s1*1/192 g1*37/640-\midiVelocity 81 s1*1/192 f1*7/120-\midiVelocity 81 s1*1/192 g1*37/640-\midiVelocity 81
  s1*1/192 f1*113/480-\midiVelocity 88
  s1*341/384 f1*37/640-\midiVelocity 81 s1*1/192 g1*37/640-\midiVelocity 81 s1*1/192 a1*7/120-\midiVelocity 88
  s1*1/192 c'1*37/640-\midiVelocity 81 s1*1/192 d'1*37/640-\midiVelocity 81 s1*1/192 f'1*37/640-\midiVelocity 81
  s1*1/192 g'1*31/64-\midiVelocity 88 s1*1/80 g'1*37/320-\midiVelocity 88
  s1*1/96 g'1*13/240-\midiVelocity 81 s1*3/640 a'1*37/640-\midiVelocity 81 s1*1/192 g'1*7/120-\midiVelocity 88
  s1*1/192 f'1*13/240-\midiVelocity 81 s1*3/640 d'1*37/640-\midiVelocity 81 s1*1/192 c'1*133/1920-\midiVelocity 81
  s1*1/160 d'1*1867/1920-\midiVelocity 88
  s1*1/80 d'1*43/384-\midiVelocity 88 s1*19/1920 d'1*9/80-\midiVelocity 81 s1*19/1920 d'1*37/320-\midiVelocity 88
  s1*1/96 c'1*43/384-\midiVelocity 81 s1*19/1920 a1*469/960-\midiVelocity 88
  s1*283/1920 f1*37/640-\midiVelocity 81 s1*1/192 g1*37/640-\midiVelocity 81 s1*1/192 a1*37/320-\midiVelocity 88
  s1*1/96 f1*223/1920-\midiVelocity 81 s1*1/96 g1*937/1920-\midiVelocity 88
  s1*259/1920 <d' f'>1*113/480-\midiVelocity 81 s1*1/80 <f' a'>1*9/80-\midiVelocity 81 s1*19/1920 <d' f'>1*63/128-\midiVelocity 88
  s1*259/1920 <a d'>1*37/640-\midiVelocity 81 s1*1/192 <a d'>1*13/240-\midiVelocity 81 s1*3/640 <g c'>1*37/320-\midiVelocity 88
  s1*1/96 <g c'>1*223/1920-\midiVelocity 81 s1*1/96 a1*37/320-\midiVelocity 88
  s1*1/96 a1*37/320-\midiVelocity 81 s1*1/96 <d' a'>1*89/384-\midiVelocity 88 s1*1/80 d'1*223/1920-\midiVelocity 88
  s1*1/96 <a d' a'>1*13/240-\midiVelocity 81 s1*3/640 <d' a'>1*37/640-\midiVelocity 81 s1*1/192 <d' a'>1*37/320-\midiVelocity 88
  s1*101/384 <d' a'>1*37/640-\midiVelocity 81 s1*1/192 <d' a'>1*37/640-\midiVelocity 81 s1*1/192 <d' a'>1*223/1920-\midiVelocity 88
  s1*101/384 <f d' f'>1*13/240-\midiVelocity 81 s1*3/640 <f d' f'>1*37/640-\midiVelocity 81 s1*1/192 <f d' f'>1*37/320-\midiVelocity 88
  s1*1/96 <a d'>1*223/1920-\midiVelocity 81 s1*1/96 <g g'>1*937/1920-\midiVelocity 88
  s1*1/80 <e a e'>1*469/960-\midiVelocity 88 s1*1/80 <e g b>1*929/1920-\midiVelocity 88
  s1*1/80 <f a c'>1*31/64-\midiVelocity 88 s1*1/80 <f a c'>1*469/1920-\midiVelocity 88
  s1*133/960 c'1*43/384-\midiVelocity 81 s1*19/1920 d'1*223/1920-\midiVelocity 88 s1*1/96 <f bes d' f'>1*13/240-\midiVelocity 81
  s1*3/640 <f bes d' f'>1*37/640-\midiVelocity 81 s1*1/192 <f bes d' f'>1*37/320-\midiVelocity 88 s1*17/128 d'1*37/320-\midiVelocity 88
  s1*1/96 <e g c' e' g'>1*37/640-\midiVelocity 81 s1*1/192 <e g c' e' g'>1*13/240-\midiVelocity 81 s1*3/640 <e g c' e' g'>1*223/1920-\midiVelocity 88
  s1*1/96 a1*37/640-\midiVelocity 81 s1*1/192 d'1*37/640-\midiVelocity 81 s1*1/192 <f a d'>1*9/80-\midiVelocity 88
  s1*19/1920 <a d'>1*37/320-\midiVelocity 81 s1*1/96 <a d'>1*37/640-\midiVelocity 88 s1*1/192 <a d'>1*37/640-\midiVelocity 81
  s1*1/192 <a d'>1*13/240-\midiVelocity 81 s1*3/640 <a d'>1*7/120-\midiVelocity 81 s1*1/192 <a d'>1*37/1920-\midiVelocity 88
  s1*1/640 <a d'>1*37/320-\midiVelocity 88
  s1*149/240 e1*37/320-\midiVelocity 88 s1*1/96 f1*223/1920-\midiVelocity 81
  s1*359/240 g'1*139/384-\midiVelocity 88 s1*1/80 a'1*223/1920-\midiVelocity 81 s1*1/96 g'1*59/1920-\midiVelocity 88
  s1*1/384 a'1*53/1920-\midiVelocity 88
  s1*1/480 g'1*37/640-\midiVelocity 81 s1*1/192 f'1*43/384-\midiVelocity 81 s1*19/1920 d'1*223/1920-\midiVelocity 88
  s1*1/96 c'1*43/384-\midiVelocity 81 s1*19/1920 d'1*383/384-\midiVelocity 88
  s1*1931/1920 a'1*237/640-\midiVelocity 88 s1*1/80 c''1*223/1920-\midiVelocity 81 s1*1/96 a'1*1883/1920-\midiVelocity 88 s1*25041/640
}

trumpetsPlaybackTwo = \fixed c' {
  s1*10741/640 g1*13/240-\midiVelocity 81 s1*3/640 f1*37/640-\midiVelocity 81 s1*1/192 g1*7/120-\midiVelocity 81
  s1*32887/1920 <d' a'>1*37/640-\midiVelocity 81 s1*1/192 <d' a'>1*37/640-\midiVelocity 81 s1*1/192 a1*9/80-\midiVelocity 88
  s1*1573/960 d'1*461/1920-\midiVelocity 88
  s1*1/80 d'1*37/320-\midiVelocity 88 s1*1/96 c'1*37/640-\midiVelocity 81 s1*1/192 d'1*13/240-\midiVelocity 81
  s1*3/640 c'1*37/640-\midiVelocity 88 s1*1/192 c'1*7/120-\midiVelocity 81 s1*1/192 c'1*37/640-\midiVelocity 81
  s1*1/192 d'1*37/640-\midiVelocity 81 s1*1/192 c'1*43/384-\midiVelocity 88 s1*19/1920 c'1*223/1920-\midiVelocity 81 s1*94301/1920
}

hornsPlaybackOne = \fixed c' {
  s1*881/1920 <a, d>1*461/1920-\midiVelocity 82 s1*1/80 <a, d>1*37/320-\midiVelocity 82 s1*1/96 <g, c>1*37/320-\midiVelocity 75
  s1*1/96 <a, d>1*31/64-\midiVelocity 82
  s1*133/960 g,1*223/1920-\midiVelocity 75 s1*1/96 a,1*23/192-\midiVelocity 82 s1*1/96 <f, c>1*37/320-\midiVelocity 75
  s1*1/96 <g, d>1*457/960-\midiVelocity 82
  s1*1/80 a,1*703/1920-\midiVelocity 82 s1*1/80 g,1*37/320-\midiVelocity 75 s1*1/96 a,1*461/1920-\midiVelocity 82
  s1*1/80 g,1*461/1920-\midiVelocity 82 s1*1/80 e,1*143/192-\midiVelocity 82
  s1*1/80 d1*437/1920-\midiVelocity 82 s1*1/80 a,1*703/1920-\midiVelocity 82 s1*1/80 g,1*37/320-\midiVelocity 75
  s1*1/96 a,1*31/64-\midiVelocity 82
  s1*1/80 a,1*37/320-\midiVelocity 82 s1*1/96 g,1*9/80-\midiVelocity 75 s1*19/1920 <a, d>1*37/320-\midiVelocity 82
  s1*1/96 <f, a, d>1*37/320-\midiVelocity 75 s1*1/96 <g, d>1*457/960-\midiVelocity 82
  s1*1/80 <e, a, c>1*953/1920-\midiVelocity 82 s1*1/80 <e, g, b,>1*473/960-\midiVelocity 82
  s1*1/80 <f, a, c>1*1891/1920-\midiVelocity 82
  s1*1/80 <f, bes,>1*937/1920-\midiVelocity 82 s1*1/80 <g, c>1*31/64-\midiVelocity 82
  s1*1/80 a,1*937/1920-\midiVelocity 82 s1*1/80 <a, d>1*9/80-\midiVelocity 82
  s1*33/128 c1*7/120-\midiVelocity 75 s1*1/192 c1*13/240-\midiVelocity 75 s1*3/640 c1*31/160-\midiVelocity 82
  s1*29/384 <f, c>1*43/384-\midiVelocity 82 s1*131/960 <f, c>1*37/320-\midiVelocity 82
  s1*127/960 <f, c>1*223/1920-\midiVelocity 82 s1*127/960 <f, c>1*37/320-\midiVelocity 82 s1*263/1920 <f, c>1*43/384-\midiVelocity 82
  s1*131/960 <f, c>1*37/320-\midiVelocity 82
  s1*127/960 <f, c>1*223/1920-\midiVelocity 82 s1*131/960 <f, c>1*223/1920-\midiVelocity 82
  s1*1331/960 f,1*37/320-\midiVelocity 82
  s1*131/960 f,1*9/80-\midiVelocity 82
  s1*2653/1920 e,1*37/320-\midiVelocity 82 s1*263/1920 f,1*37/320-\midiVelocity 82
  s1*127/960 f,1*223/1920-\midiVelocity 82 s1*151/240 e,1*113/480-\midiVelocity 82
  s1*1/80 <e, d>1*151/640-\midiVelocity 82 s1*1/80 d1*473/960-\midiVelocity 82 s1*1/80 f,1*113/480-\midiVelocity 82
  s1*1/80 f,1*461/1920-\midiVelocity 82 s1*497/960 e,1*461/1920-\midiVelocity 82
  s1*1/80 e,1*23/96-\midiVelocity 82
  s1*391/384 a1*9/80-\midiVelocity 82 s1*253/1920 a1*37/320-\midiVelocity 82 s1*17/128 a1*193/1920-\midiVelocity 82
  s1*259/1920 g1*223/1920-\midiVelocity 82 s1*131/960 f1*703/960-\midiVelocity 82
  s1*1/80 d1*461/1920-\midiVelocity 82 s1*1/80 c1*237/320-\midiVelocity 82
  s1*1/80 f1*223/1920-\midiVelocity 82 s1*1/96 d1*37/320-\midiVelocity 75 s1*1/96 <f, c f>1*461/1920-\midiVelocity 82
  s1*1/80 f,1*461/1920-\midiVelocity 82 s1*1/80 a,1*119/480-\midiVelocity 82
  <f, a,>1*151/640-\midiVelocity 82 s1*1/80 g,1*31/64-\midiVelocity 82 s1*1/80 <g, c>1*23/96-\midiVelocity 82
  s1*1/80 <g, c g>1*89/384-\midiVelocity 82 s1*1/80 g,1*461/1920-\midiVelocity 82 s1*1/80 <e, a,>1*461/1920-\midiVelocity 82
  s1*1/80 <d a>1*929/1920-\midiVelocity 82
  s1*1/80 d1*473/960-\midiVelocity 82 s1*1/80 d1*119/480-\midiVelocity 82
  <e, a,>1*437/1920-\midiVelocity 82 s1*1/80 <a, d>1*469/1920-\midiVelocity 82 s1*1/80 <a, d>1*461/1920-\midiVelocity 82 s1*1/80 <f, bes,>1*23/96-\midiVelocity 82
  s1*1/80 <f, bes, c>1*461/1920-\midiVelocity 82 s1*1/80 <c g>1*31/64-\midiVelocity 82 s1*1/80 e,1*113/480-\midiVelocity 82
  s1*1/80 <e, a,>1*159/640-\midiVelocity 82 s1*1/80 a1*1867/1920-\midiVelocity 82
  s1*1/80 <a, d>1*229/640-\midiVelocity 82 s1*1/80 <g, c>1*43/384-\midiVelocity 75 s1*19/1920 <a, d a>1*469/960-\midiVelocity 82
  s1*283/1920 <g, c>1*37/320-\midiVelocity 75 s1*1/96 <a, d>1*37/320-\midiVelocity 82 s1*1/96 <f, c>1*223/1920-\midiVelocity 75
  s1*1/96 <g, d>1*937/1920-\midiVelocity 82
  s1*1/80 <a, d>1*229/640-\midiVelocity 82 s1*1/80 <g, c>1*9/80-\midiVelocity 75 s1*19/1920 <a, d>1*23/96-\midiVelocity 82
  s1*1/80 <g, c>1*461/1920-\midiVelocity 82 s1*1/80 <e, a,>1*9/80-\midiVelocity 82 s1*19/1920 <e, a,>1*139/384-\midiVelocity 75
  s1*1/80 a,1*929/1920-\midiVelocity 82
  s1*1/80 a,1*139/384-\midiVelocity 82 s1*1/80 g,1*9/80-\midiVelocity 75 s1*19/1920 a,1*953/1920-\midiVelocity 82
  s1*1/80 a,1*223/1920-\midiVelocity 82 s1*1/96 g,1*43/384-\midiVelocity 75 s1*19/1920 a,1*37/320-\midiVelocity 82
  s1*1/96 <f, c>1*223/1920-\midiVelocity 75 s1*1/96 <g, d>1*937/1920-\midiVelocity 82
  s1*1/80 <e, a,>1*469/960-\midiVelocity 82 s1*1/80 <e, b,>1*929/1920-\midiVelocity 82
  s1*1/80 f,1*1423/1920-\midiVelocity 82
  s1*25/96 <f, bes,>1*31/64-\midiVelocity 82 s1*1/80 <g, c>1*937/1920-\midiVelocity 82
  s1*1/80 <a, d>1*9/80-\midiVelocity 82 s1*19/1920 <a, d>1*37/320-\midiVelocity 75 s1*1/96 <a, d>1*37/640-\midiVelocity 82
  s1*1/192 <a, d>1*37/640-\midiVelocity 75 s1*1/192 <a, d>1*13/240-\midiVelocity 75 s1*3/640 <a, d>1*7/120-\midiVelocity 75
  s1*1/192 <a, d>1*37/1920-\midiVelocity 82 s1*1/640 <a, d>1*37/320-\midiVelocity 82
  s1*707/1920 a,1*325/384-\midiVelocity 82
  s1*1/80 <g, c>1*37/320-\midiVelocity 75 s1*1/96 <a, d>1*461/1920-\midiVelocity 82 s1*1/80 f,1*469/1920-\midiVelocity 82
  s1*1/80 g,1*37/160-\midiVelocity 82
  s1*1/80 f,1*223/1920-\midiVelocity 82
  s1*543/160 f,1*461/1920-\midiVelocity 82 s1*1/80 g,1*461/1920-\midiVelocity 82
  s1*1/80 f,1*23/192-\midiVelocity 82 s1*127/960 g,1*457/960-\midiVelocity 82 s1*1/80 a,1*937/1920-\midiVelocity 82
  s1*727/960 a,1*9/80-\midiVelocity 68 s1*19/1920 a,1*23/192-\midiVelocity 61
  s1*601/480 f,1*461/1920-\midiVelocity 82 s1*1/80 g,1*23/96-\midiVelocity 82
  s1*1/80 f,1*223/1920-\midiVelocity 82 s1*327/640 <a, a>1*223/1920-\midiVelocity 75 s1*1/96 <g, g>1*139/384-\midiVelocity 82
  s1*1/80 <f, f>1*37/320-\midiVelocity 75 s1*1/96 <a, a>1*31/64-\midiVelocity 82 s1*1/80 <g, c>1*113/480-\midiVelocity 82
  s1*1/80 <a, a>1*223/1920-\midiVelocity 82 s1*1/96 c1*43/384-\midiVelocity 75 s1*19/1920 <a, d>1*139/384-\midiVelocity 82
  s1*1721/1920 f,1*461/1920-\midiVelocity 82 s1*1/80 g,1*151/640-\midiVelocity 82
  s1*1/80 f,1*37/320-\midiVelocity 82 s1*131/960 g,1*151/320-\midiVelocity 82 s1*1/80 a,1*937/1920-\midiVelocity 82
  s1*391/384 f,1*223/1920-\midiVelocity 82 s1*131/960 f,1*151/640-\midiVelocity 82 s1*1/80 f,1*37/320-\midiVelocity 82
  s1*263/1920 f,1*37/320-\midiVelocity 82 s1*131/960 f,1*223/1920-\midiVelocity 82 s1*131/960 f1*473/960-\midiVelocity 82
  s1*1/80 f,1*37/320-\midiVelocity 82 s1*1/96 d1*223/1920-\midiVelocity 75 s1*1/96 c1*929/1920-\midiVelocity 82
  s1*1/80 c1*937/1920-\midiVelocity 82
  s1*1/80 f1*461/1920-\midiVelocity 82 s1*1/80 f1*13/240-\midiVelocity 82 s1*3/640 g1*7/120-\midiVelocity 75
  s1*1/192 a1*37/640-\midiVelocity 75 s1*131/1920 a1*473/960-\midiVelocity 82
  s1*1/80 g1*63/128-\midiVelocity 82 s1*1/80 g1*31/320-\midiVelocity 82
  s1*1/120 g1*13/240-\midiVelocity 75 s1*3/640 a1*7/120-\midiVelocity 75 s1*1/192 c1*43/384-\midiVelocity 82
  s1*19/1920 d1*37/640-\midiVelocity 75 s1*1/192 f1*37/640-\midiVelocity 75 s1*1/192 d1*469/1920-\midiVelocity 82
  s1*1/80 f1*159/640-\midiVelocity 82 s1*1/80 <d a>1*473/960-\midiVelocity 82
  s1*1/80 d1*961/1920-\midiVelocity 82 s1*1/80 d1*881/1920-\midiVelocity 82
  s1*1/80 d1*11/30-\midiVelocity 82 s1*1/80 e1*37/320-\midiVelocity 75 s1*1/96 f1*37/320-\midiVelocity 82
  s1*1/96 f1*7/128-\midiVelocity 75 s1*3/640 g1*37/640-\midiVelocity 75 s1*1/192 a1*37/640-\midiVelocity 82
  s1*1/192 c1*37/640-\midiVelocity 75 s1*253/1920 g1*63/128-\midiVelocity 82 s1*1/80 g1*509/1920-\midiVelocity 82
  s1*97/480 d1*159/320-\midiVelocity 75 s1*1/80 d1*113/640-\midiVelocity 82
  s1*1/80 f1*37/640-\midiVelocity 75 s1*1/192 g1*7/120-\midiVelocity 82 s1*1/192 a1*37/640-\midiVelocity 75
  s1*21/160 a,1*223/1920-\midiVelocity 82 s1*1/96 a,1*37/320-\midiVelocity 75 s1*1/96 a,1*37/320-\midiVelocity 82
  s1*1/96 a,1*223/1920-\midiVelocity 75 s1*1/96 a,1*37/320-\midiVelocity 82
  s1*1/96 a,1*223/1920-\midiVelocity 75 s1*1/96 g,1*23/96-\midiVelocity 82
  s1*97/128 a1*13/240-\midiVelocity 82 s1*13/192 a1*37/640-\midiVelocity 75 s1*1/192 g1*37/640-\midiVelocity 75
  s1*1/192 a1*17/96-\midiVelocity 82 s1*1/80 g1*37/640-\midiVelocity 75 s1*1/192 f1*237/640-\midiVelocity 82
  s1*1/80 d1*223/1920-\midiVelocity 75 s1*1/96 f1*43/384-\midiVelocity 82 s1*19/1920 d1*223/1920-\midiVelocity 75
  s1*1/96 c1*37/160-\midiVelocity 82 s1*1/80 f1*37/640-\midiVelocity 82 s1*1/192 g1*7/120-\midiVelocity 75
  s1*1/192 a1*37/640-\midiVelocity 75 s1*131/1920 a,1*929/1920-\midiVelocity 82
  s1*1/80 g,1*461/1920-\midiVelocity 82 s1*1/80 g,1*223/1920-\midiVelocity 82 s1*131/960 g,1*461/1920-\midiVelocity 82
  s1*1/80 g,1*461/1920-\midiVelocity 82 s1*1/80 g,1*109/480-\midiVelocity 82 s1*509/1920 a1*473/960-\midiVelocity 82
  s1*133/960 a1*37/640-\midiVelocity 75 s1*131/1920 a1*7/120-\midiVelocity 82 s1*1/192 g1*37/640-\midiVelocity 75
  s1*1/192 f1*37/640-\midiVelocity 75 s1*1/192 g1*37/640-\midiVelocity 75 s1*1/192 f1*151/640-\midiVelocity 82
  s1*1/80 d1*17/96-\midiVelocity 82 s1*1/80 c1*37/640-\midiVelocity 75 s1*1/192 d1*113/480-\midiVelocity 82
  s1*1/80 <a, d>1*9/80-\midiVelocity 82 s1*87/640 f1*43/384-\midiVelocity 82
  s1*19/1920 <c f>1*7/120-\midiVelocity 75 s1*1/192 <d g>1*37/640-\midiVelocity 75 s1*1/192 <bes, f>1*43/384-\midiVelocity 82
  s1*19/1920 a1*37/640-\midiVelocity 75 s1*11/160 g1*63/128-\midiVelocity 82 s1*1/80 g,1*31/64-\midiVelocity 82
  s1*25/96 a1*139/192-\midiVelocity 82
  s1*1/80 <a, d>1*11/30-\midiVelocity 82 s1*1/80 g,1*37/320-\midiVelocity 75 s1*1/96 <a, a>1*937/1920-\midiVelocity 82
  s1*89/640 g,1*37/320-\midiVelocity 75 s1*1/96 <a, a>1*223/1920-\midiVelocity 82 s1*1/96 <c f>1*37/320-\midiVelocity 75
  s1*1/96 <g, d g>1*31/64-\midiVelocity 82
  s1*1/80 a,1*703/1920-\midiVelocity 82 s1*1/80 f1*37/320-\midiVelocity 75 s1*1/96 d1*237/640-\midiVelocity 82
  s1*89/640 a,1*139/192-\midiVelocity 82
  s1*509/1920 a,1*703/1920-\midiVelocity 82 s1*1/80 g,1*37/320-\midiVelocity 75 s1*1/96 a,1*469/960-\midiVelocity 82
  s1*43/320 g,1*37/320-\midiVelocity 75 s1*1/96 <a, f>1*223/1920-\midiVelocity 82 s1*1/96 <c a>1*43/384-\midiVelocity 75
  s1*19/1920 <g, d g>1*913/1920-\midiVelocity 82
  s1*1/80 <a, c e>1*469/960-\midiVelocity 82 s1*1/80 <g, b, e g b>1*159/320-\midiVelocity 82
  s1*1/80 <a, c f a>1*937/1920-\midiVelocity 82 s1*1/80 f1*221/640-\midiVelocity 82
  s1*133/960 <bes,,-\midiVelocity 79 f,-\midiVelocity 79 bes,-\midiVelocity 82>1*469/960 s1*1/80 <c,-\midiVelocity 79 g,-\midiVelocity 79 c-\midiVelocity 82>1*63/128
  s1*1/80 <d,-\midiVelocity 79 f,-\midiVelocity 79 a,-\midiVelocity 82>1*473/960 s1*1/80 <d,-\midiVelocity 79 f,-\midiVelocity 79 a,-\midiVelocity 79 d-\midiVelocity 82 a-\midiVelocity 82 d'-\midiVelocity 79>1*37/320
}

hornsPlaybackTwo = \fixed c' {
  s1*3329/960 a,1*37/320-\midiVelocity 82 s1*1/96 a,1*13/240-\midiVelocity 75 s1*3/640 a,1*7/120-\midiVelocity 75
  s1*1/192 g,1*37/320-\midiVelocity 82 s1*1/96 g,1*43/384-\midiVelocity 75 s1*19/1920 d1*223/1920-\midiVelocity 82
  s1*1/96 d1*37/640-\midiVelocity 75 s1*1/192 d1*21/320-\midiVelocity 75 s1*119/320 d1*37/640-\midiVelocity 75
  s1*1/192 d1*7/120-\midiVelocity 75 s1*1/192 d1*23/96-\midiVelocity 82
  s1*259/1920 d1*37/640-\midiVelocity 75 s1*1/192 d1*37/640-\midiVelocity 75 s1*1/192 d1*151/640-\midiVelocity 82
  s1*133/960 d1*7/120-\midiVelocity 75 s1*1/192 d1*13/240-\midiVelocity 75
  s1*901/240 d1*37/320-\midiVelocity 82 s1*1/96 d1*7/120-\midiVelocity 75 s1*1/192 d1*37/640-\midiVelocity 75
  s1*1/192 d1*13/240-\midiVelocity 82 s1*3/640 d1*37/640-\midiVelocity 75 s1*1/192 d1*37/640-\midiVelocity 75
  s1*1/192 d1*37/640-\midiVelocity 75
  s1*945/128 c1*43/384-\midiVelocity 75 s1*989/1920 d1*37/320-\midiVelocity 82
  s1*1/96 f1*43/384-\midiVelocity 75 s1*19/1920 a1*223/1920-\midiVelocity 82
  s1*653/640 g1*37/320-\midiVelocity 75
  s1*6953/1920 d1*37/320-\midiVelocity 75 s1*33/64 f1*37/640-\midiVelocity 82 s1*1/192 g1*37/640-\midiVelocity 75
  s1*1/192 a1*7/120-\midiVelocity 75 s1*131/1920 f,1*113/480-\midiVelocity 82
  s1*1697/1920 g1*37/640-\midiVelocity 75 s1*1/192 a1*37/640-\midiVelocity 75 s1*483/640 <f, bes,>1*113/480-\midiVelocity 82
  s1*1/80 <f, bes,>1*151/640-\midiVelocity 82 s1*1/80 <g, a>1*461/1920-\midiVelocity 82 s1*1/80 g,1*461/1920-\midiVelocity 82
  s1*1/80 <e, a, f>1*113/480-\midiVelocity 82
  s1*1/80 d1*79/480-\midiVelocity 82 s1*1/80 c1*37/640-\midiVelocity 75 s1*149/384 e1*223/1920-\midiVelocity 75
  s1*1/96 f1*37/320-\midiVelocity 82
  s1*1/96 <c f>1*37/320-\midiVelocity 75 s1*1/96 f1*223/1920-\midiVelocity 82 s1*1/96 f1*37/320-\midiVelocity 75
  s1*1/96 g,1*159/640-\midiVelocity 82 g,1*151/640-\midiVelocity 82 s1*1/80 a,1*121/960-\midiVelocity 82
  a,1*43/384-\midiVelocity 75 s1*19/1920 g1*7/120-\midiVelocity 82 s1*1/192 g1*13/240-\midiVelocity 75 s1*3/640 <f a>1*37/640-\midiVelocity 75
  s1*1/192 f1*133/1920-\midiVelocity 75 s1*1/160 d1*469/1920-\midiVelocity 82 <a, d>1*37/320-\midiVelocity 82 s1*17/128 <a, d>1*43/384-\midiVelocity 82
  s1*253/1920 <a, d>1*223/1920-\midiVelocity 82
  s1*6977/1920 d1*37/320-\midiVelocity 82
  s1*1/96 d1*37/320-\midiVelocity 75 s1*1/96 d1*9/80-\midiVelocity 82
  s1*3011/960 c1*31/64-\midiVelocity 82 s1*1/80 c1*469/1920-\midiVelocity 82
  s1*723/320 d1*223/1920-\midiVelocity 82 s1*1/96 d1*37/320-\midiVelocity 75 s1*101/384 d1*131/384-\midiVelocity 82
  s1*31487/1920 f,1*223/1920-\midiVelocity 82 s1*131/960 f,1*37/320-\midiVelocity 82
  s1*263/1920 <c a>1*37/640-\midiVelocity 82 s1*1/192 d1*37/640-\midiVelocity 75 s1*1/192 a1*37/640-\midiVelocity 75
  s1*1/192 g1*7/120-\midiVelocity 75 s1*1/192 a1*113/640-\midiVelocity 82 s1*1/80 g1*37/640-\midiVelocity 75
  s1*1/192 f1*89/384-\midiVelocity 82
  s1*649/640 f,1*37/320-\midiVelocity 82
  s1*263/1920 f,1*37/320-\midiVelocity 82
  s1*1669/1920 g1*37/640-\midiVelocity 82 s1*1/192 f1*13/240-\midiVelocity 75 s1*251/1920 g,1*77/640-\midiVelocity 82
  s1*131/960 e,1*77/640-\midiVelocity 82 s1*9/64 f,1*37/320-\midiVelocity 82
  s1*263/1920 f,1*37/320-\midiVelocity 82 s1*9/40 a1*149/1920-\midiVelocity 75 s1*47/960 a1*41/960-\midiVelocity 75
  s1*7/1920 g1*37/640-\midiVelocity 82 s1*1/192 f1*37/640-\midiVelocity 75 s1*1/192 g1*37/640-\midiVelocity 75
  s1*1/192 f1*37/640-\midiVelocity 75 s1*1/192 f1*213/640-\midiVelocity 82
  s1*1/80 f1*37/640-\midiVelocity 75
  s1*1091/160 bes,1*37/320-\midiVelocity 82
  s1*249/64 a1*37/640-\midiVelocity 82 s1*1/192 g1*13/240-\midiVelocity 75 s1*21/160 g,1*23/96-\midiVelocity 82
  s1*1/80 <g, d>1*223/1920-\midiVelocity 82 s1*131/960 <a, g>1*151/640-\midiVelocity 82
  s1*1/80 <a, g>1*37/320-\midiVelocity 82 s1*1/96 a1*13/240-\midiVelocity 75 s1*3/640 g1*7/120-\midiVelocity 75
  s1*81/320 a,1*67/640-\midiVelocity 82
  s1*1129/640 f1*37/640-\midiVelocity 75 s1*1/192 g1*37/640-\midiVelocity 75
  s1*483/640 d1*37/320-\midiVelocity 82 s1*1/96 d1*37/640-\midiVelocity 75 s1*1/192 d1*37/640-\midiVelocity 75
  s1*1/192 d1*223/1920-\midiVelocity 82 s1*131/960 a,1*469/1920-\midiVelocity 82
  s1*1/80 g,1*461/1920-\midiVelocity 82 s1*1/80 a1*43/384-\midiVelocity 82 s1*19/1920 a1*37/640-\midiVelocity 75
  s1*1/192 a1*7/120-\midiVelocity 75 s1*1/192 g1*43/384-\midiVelocity 82 s1*19/1920 g1*109/480-\midiVelocity 75
  s1*2917/1920 f1*37/640-\midiVelocity 75 s1*1/192 f1*37/640-\midiVelocity 75
  s1*2627/960 f1*223/1920-\midiVelocity 79 s1*1/96 <d-\midiVelocity 72 f-\midiVelocity 75>1*37/640 s1*1/192 <d-\midiVelocity 72 f-\midiVelocity 75>1*13/240
  s1*3/640 <d-\midiVelocity 79 f-\midiVelocity 82>1*37/320
  s1*101/384 <d-\midiVelocity 72 g-\midiVelocity 75>1*37/640 s1*1/192 <d-\midiVelocity 72 g-\midiVelocity 75>1*7/120 s1*1/192 <d-\midiVelocity 79 g-\midiVelocity 82>1*37/320
  s1*131/960 <d a>1*223/1920-\midiVelocity 82 s1*1/96 <d a>1*37/640-\midiVelocity 75 s1*1/192 <d a>1*37/640-\midiVelocity 75
  s1*1/192 <d a>1*37/640-\midiVelocity 82 s1*1/192 <d a>1*7/120-\midiVelocity 75 s1*1/192 <d a>1*37/640-\midiVelocity 75
  s1*1/192 <d a>1*37/640-\midiVelocity 75 s1*29/240
}

hornsPlaybackThree = \fixed c' {
  s1*855/32 a1*37/320-\midiVelocity 82 s1*1/96 g1*223/1920-\midiVelocity 75
  s1*643/320 <g, g>1*37/320-\midiVelocity 82
  s1*1/96 g1*13/240-\midiVelocity 75 s1*3/640 a1*37/640-\midiVelocity 75 s1*511/1920 a,1*9/80-\midiVelocity 82
  s1*6931/240 f,1*37/320-\midiVelocity 82 s1*131/960 f,1*223/1920-\midiVelocity 82
  s1*797/192 e,1*223/1920-\midiVelocity 82 s1*735/32
}

trombonesPlaybackOne = \fixed c' {
  s1*881/1920 d,1*461/1920-\midiVelocity 79 s1*1/80 d,1*37/320-\midiVelocity 79 s1*1/96 c,1*37/320-\midiVelocity 72
  s1*1/96 d,1*31/64-\midiVelocity 79
  s1*133/960 c,1*223/1920-\midiVelocity 72 s1*1/96 d,1*23/192-\midiVelocity 79
  s1*5/8 d,1*703/1920-\midiVelocity 79 s1*1/80 c,1*37/320-\midiVelocity 72 s1*1/96 d,1*461/1920-\midiVelocity 79
  s1*1/80 c,1*461/1920-\midiVelocity 79 s1*1/80 a,,1*143/192-\midiVelocity 79
  s1*97/384 d,1*703/1920-\midiVelocity 79 s1*1/80 c,1*37/320-\midiVelocity 72 s1*1/96 d,1*31/64-\midiVelocity 79
  s1*1/80 d,1*37/320-\midiVelocity 79 s1*1/96 c,1*9/80-\midiVelocity 72 s1*19/1920 d,1*37/320-\midiVelocity 79
  s1*5/8 a,,1*953/1920-\midiVelocity 79 s1*1/80 <e,, b,,>1*473/960-\midiVelocity 79
  s1*1/80 <f,, c,>1*1891/1920-\midiVelocity 79
  s1*1/80 bes,,1*937/1920-\midiVelocity 79 s1*1/80 c,1*31/64-\midiVelocity 79
  s1*1/80 d,1*937/1920-\midiVelocity 79 s1*1/80 d,1*9/80-\midiVelocity 79
  s1*1247/1920 c,1*43/384-\midiVelocity 79 s1*131/960 c,1*37/320-\midiVelocity 79
  s1*127/960 c,1*223/1920-\midiVelocity 79 s1*127/960 c,1*37/320-\midiVelocity 79 s1*263/1920 c,1*43/384-\midiVelocity 79
  s1*131/960 c,1*37/320-\midiVelocity 79
  s1*127/960 c,1*223/1920-\midiVelocity 79 s1*131/960 c,1*223/1920-\midiVelocity 79 s1*41/320 <f,, c,>1*37/320-\midiVelocity 79
  s1*263/1920 <f,, c,>1*37/320-\midiVelocity 79
  s1*131/960 <f,, c,>1*9/80-\midiVelocity 79 s1*87/640 <f,, c,>1*37/320-\midiVelocity 79 s1*263/1920 <f,, c,>1*37/320-\midiVelocity 79
  s1*263/1920 bes,,1*37/320-\midiVelocity 79
  s1*131/960 bes,,1*9/80-\midiVelocity 79 s1*87/640 <g,, d,>1*223/1920-\midiVelocity 79 s1*127/960 <g,, d,>1*5/48-\midiVelocity 79
  s1*13/96 <g,, c,>1*223/1920-\midiVelocity 79
  s1*131/960 <g,, c,>1*223/1920-\midiVelocity 79 s1*131/960 <g,, c,>1*37/320-\midiVelocity 79 s1*263/1920 a,,1*37/320-\midiVelocity 79
  s1*263/1920 bes,,1*37/320-\midiVelocity 79
  s1*127/960 bes,,1*223/1920-\midiVelocity 79 s1*131/960 <g,, d,>1*9/80-\midiVelocity 79 s1*87/640 <g,, d,>1*89/384-\midiVelocity 79
  s1*1/80 a,,1*113/480-\midiVelocity 79
  s1*1/80 a,,1*151/640-\midiVelocity 79 s1*1/80 <a,, d,>1*461/1920-\midiVelocity 79 s1*1/80 <a,, d,>1*461/1920-\midiVelocity 79
  s1*1/80 bes,,1*113/480-\midiVelocity 79
  s1*1/80 bes,,1*461/1920-\midiVelocity 79 s1*1/80 <g,, d,>1*461/1920-\midiVelocity 79 s1*1/80 <g,, d,>1*461/1920-\midiVelocity 79
  s1*1/80 a,,1*461/1920-\midiVelocity 79
  s1*1/80 a,,1*23/96-\midiVelocity 79 s1*1/80 <d,, a,,>1*151/640-\midiVelocity 79 s1*1/80 <d,, a,,>1*461/1920-\midiVelocity 79
  s1*331/640 <f,, c,>1*89/384-\midiVelocity 79 s1*1/80 <f,, c,>1*151/640-\midiVelocity 79 s1*1/80 <f,, c,>1*107/480-\midiVelocity 79
  s1*1/80 <f,, c,>1*461/1920-\midiVelocity 79 s1*1/80 <f,,-\midiVelocity 79 c,-\midiVelocity 79 f,-\midiVelocity 78>1*151/640 s1*1/80 <f,, c,>1*151/640-\midiVelocity 79
  s1*1/80 <f,, c,>1*113/480-\midiVelocity 79
  s1*1/80 <f,, c,>1*461/1920-\midiVelocity 79 s1*1/80 <f,, c,>1*461/1920-\midiVelocity 79 s1*1/80 <f,, c,>1*151/640-\midiVelocity 79
  s1*1/80 <f,, c,>1*23/96-\midiVelocity 79
  s1*1/80 <f,, c,>1*461/1920-\midiVelocity 79 s1*1/80 <f,,-\midiVelocity 79 c,-\midiVelocity 79 f,-\midiVelocity 78>1*461/1920 s1*1/80 <f,,-\midiVelocity 79 c,-\midiVelocity 79 f,-\midiVelocity 78>1*461/1920
  s1*1/80 bes,,1*113/480-\midiVelocity 79
  s1*1/80 bes,,1*151/640-\midiVelocity 79 s1*1/80 <g,, d,>1*151/640-\midiVelocity 79 s1*1/80 <g,, d,>1*151/640-\midiVelocity 79
  s1*1/80 <g,, c,>1*23/96-\midiVelocity 79
  s1*1/80 <g,, c,>1*89/384-\midiVelocity 79 s1*1/80 <g,, d,>1*461/1920-\midiVelocity 79 s1*1/80 <a,,-\midiVelocity 79 f,-\midiVelocity 78>1*461/1920
  s1*1/80 <d, f,>1*929/1920-\midiVelocity 78
  s1*1/80 f,1*473/960-\midiVelocity 78 s1*1/80 <d, f,>1*913/1920-\midiVelocity 78
  s1*1/80 d,1*469/1920-\midiVelocity 79 s1*1/80 d,1*461/1920-\midiVelocity 79 s1*1/80 f,1*63/128-\midiVelocity 78
  s1*1/80 <g,, d,>1*151/640-\midiVelocity 79 s1*1/80 <g,, d,>1*151/640-\midiVelocity 79 s1*1/80 a,,1*113/480-\midiVelocity 79
  s1*1/80 a,,1*159/640-\midiVelocity 79 s1*1/80 d,1*9/80-\midiVelocity 79 s1*253/1920 d,1*37/320-\midiVelocity 79
  s1*17/128 d,1*43/384-\midiVelocity 79
  s1*253/1920 d,1*223/1920-\midiVelocity 79 s1*127/960 d,1*229/640-\midiVelocity 79 s1*1/80 c,1*43/384-\midiVelocity 72
  s1*19/1920 d,1*469/960-\midiVelocity 79
  s1*283/1920 c,1*37/320-\midiVelocity 72 s1*1/96 d,1*37/320-\midiVelocity 79
  s1*51/80 d,1*229/640-\midiVelocity 79 s1*1/80 c,1*9/80-\midiVelocity 72 s1*19/1920 d,1*23/96-\midiVelocity 79
  s1*1/80 c,1*461/1920-\midiVelocity 79 s1*1/80 a,,1*9/80-\midiVelocity 79 s1*19/1920 a,,1*139/384-\midiVelocity 72
  s1*1/80 <a,, d,>1*929/1920-\midiVelocity 79
  s1*1/80 d,1*139/384-\midiVelocity 79 s1*1/80 c,1*9/80-\midiVelocity 72 s1*19/1920 d,1*953/1920-\midiVelocity 79
  s1*1/80 d,1*223/1920-\midiVelocity 79 s1*1/96 c,1*43/384-\midiVelocity 72 s1*19/1920 d,1*37/320-\midiVelocity 79
  s1*263/1920 <g,, d,>1*937/1920-\midiVelocity 79
  s1*1/80 a,,1*469/960-\midiVelocity 79 s1*1/80 <e,, b,,>1*929/1920-\midiVelocity 79
  s1*1/80 <f,, c,>1*1423/1920-\midiVelocity 79
  s1*25/96 bes,,1*31/64-\midiVelocity 79 s1*1/80 c,1*937/1920-\midiVelocity 79
  s1*1/80 d,1*97/192-\midiVelocity 79 s1*1/80 d,1*37/320-\midiVelocity 79
  s1*707/1920 d,1*325/384-\midiVelocity 79
  s1*1/80 c,1*37/320-\midiVelocity 72 s1*1/96 d,1*461/1920-\midiVelocity 79 s1*1/80 <f,, c,>1*469/1920-\midiVelocity 79
  s1*1/80 <g,, d,>1*37/160-\midiVelocity 79
  s1*1/80 <f,, c,>1*223/1920-\midiVelocity 79 s1*1/96 <c,, c,>1*37/320-\midiVelocity 72 s1*1/96 <d,, d,>1*1891/1920-\midiVelocity 79
  s1*1/80 <d,, d,>1*473/960-\midiVelocity 79 s1*1/80 <c,, c,>1*23/96-\midiVelocity 79
  s1*1/80 <a,,, a,,>1*223/1920-\midiVelocity 79 s1*1/96 <c,, c,>1*37/320-\midiVelocity 72 s1*1/96 <d,, d,>1*89/240-\midiVelocity 79
  s1*63/128 <c,, c,>1*23/192-\midiVelocity 72 s1*1/96 <d,, d,>1*469/1920-\midiVelocity 79 s1*1/80 f,,1*461/1920-\midiVelocity 79
  s1*1/80 g,,1*461/1920-\midiVelocity 79
  s1*1/80 f,,1*23/192-\midiVelocity 79 s1*1/96 c,1*43/384-\midiVelocity 72 s1*19/1920 g,,1*457/960-\midiVelocity 79
  s1*1/80 a,,1*937/1920-\midiVelocity 79
  s1*1/80 <d,, d,>1*1891/1920-\midiVelocity 79
  s1*1/80 <d,, d,>1*461/960-\midiVelocity 79
  s1*743/1920 <c,, c,>1*43/384-\midiVelocity 72 s1*19/1920 <d,, d,>1*461/1920-\midiVelocity 79 s1*1/80 f,,1*461/1920-\midiVelocity 79
  s1*1/80 g,,1*23/96-\midiVelocity 79
  s1*1/80 f,,1*223/1920-\midiVelocity 79 s1*1/96 <c,, c,>1*37/320-\midiVelocity 72 s1*1/96 <d,, d,>1*139/384-\midiVelocity 79
  s1*307/480 <d,, d,>1*31/64-\midiVelocity 79 s1*1/80 c,1*113/480-\midiVelocity 79
  s1*1/80 a,,1*223/1920-\midiVelocity 79 s1*1/96 c,1*43/384-\midiVelocity 72 s1*19/1920 d,1*139/384-\midiVelocity 79
  s1*497/960 c,1*37/320-\midiVelocity 72 s1*1/96 d,1*461/1920-\midiVelocity 79
  s1*307/480 c,1*37/320-\midiVelocity 72
  s1*637/640 d,1*1907/1920-\midiVelocity 79
  s1*1/80 <f,, c,>1*223/1920-\midiVelocity 79 s1*131/960 <f,, c,>1*151/640-\midiVelocity 79 s1*1/80 <f,, c,>1*37/320-\midiVelocity 79
  s1*263/1920 <f,, c,>1*37/320-\midiVelocity 79 s1*131/960 <f,, c,>1*223/1920-\midiVelocity 79 s1*131/960 <f,, c,>1*223/1920-\midiVelocity 79
  s1*131/960 <f,, c,>1*37/320-\midiVelocity 79
  s1*263/1920 <f,, c,>1*37/320-\midiVelocity 79 s1*263/1920 <f,, c,>1*37/320-\midiVelocity 79 s1*131/960 <f,, c,>1*223/1920-\midiVelocity 79
  s1*41/320 <f,, c,>1*37/320-\midiVelocity 79
  s1*17/128 <f,, c,>1*37/320-\midiVelocity 79 s1*131/960 <f,, c,>1*223/1920-\midiVelocity 79 s1*131/960 <f,, c,>1*9/80-\midiVelocity 79
  s1*87/640 <bes,,-\midiVelocity 79 f,-\midiVelocity 78>1*37/320
  s1*263/1920 <bes,,-\midiVelocity 79 f,-\midiVelocity 78>1*37/320 s1*263/1920 <g,, d,>1*37/320-\midiVelocity 79 s1*131/960 <g,, d,>1*223/1920-\midiVelocity 79
  s1*131/960 <g,, c,>1*31/320-\midiVelocity 79
  s1*251/1920 <g,, c,>1*43/384-\midiVelocity 79 s1*87/640 <c,,-\midiVelocity 78 g,,-\midiVelocity 79 c,-\midiVelocity 79>1*77/640 s1*131/960 <a,,-\midiVelocity 79 e,-\midiVelocity 78>1*77/640
  s1*9/64 <bes,,-\midiVelocity 79 f,-\midiVelocity 78>1*37/320
  s1*263/1920 <bes,,-\midiVelocity 79 f,-\midiVelocity 78>1*37/320 s1*263/1920 <g,, d,>1*23/192-\midiVelocity 79 s1*271/1920 <g,, d,>1*37/320-\midiVelocity 79
  s1*131/960 <a,,-\midiVelocity 79 e,-\midiVelocity 78>1*223/1920
  s1*103/960 <a,, e,>1*43/384-\midiVelocity 78 s1*87/640 <d,, a,, d,>1*223/1920-\midiVelocity 78 s1*131/960 <d,, a,, d,>1*223/1920-\midiVelocity 78
  s1*131/960 <bes,, f,>1*37/320-\midiVelocity 78
  s1*17/128 <bes,, f,>1*37/320-\midiVelocity 78 s1*263/1920 <g,, d,>1*37/320-\midiVelocity 78 s1*131/960 <g,, d,>1*223/1920-\midiVelocity 78
  s1*131/960 <a,, e,>1*43/384-\midiVelocity 78
  s1*131/960 <a,, e,>1*13/480-\midiVelocity 78 s1*23/120 <d,, a,,>1*37/320-\midiVelocity 71 s1*271/1920 <d,, a,,>1*37/320-\midiVelocity 78
  s1*263/1920 <d,, a,,>1*37/320-\midiVelocity 78
  s1*131/960 c,1*461/1920-\midiVelocity 78 s1*1/80 <f,, c,>1*223/1920-\midiVelocity 78 s1*131/960 <f,, c,>1*37/320-\midiVelocity 78
  s1*263/1920 <f,, c,>1*37/320-\midiVelocity 78
  s1*263/1920 <f,, c,>1*23/192-\midiVelocity 78 s1*127/960 <f,, c, f,>1*9/80-\midiVelocity 78 s1*19/1920 f,1*43/384-\midiVelocity 71
  s1*19/1920 <f,, c, f,>1*223/1920-\midiVelocity 78 s1*1/96 f,1*37/320-\midiVelocity 71 s1*1/96 <f,, c, f,>1*43/384-\midiVelocity 78
  s1*19/1920 f,1*223/1920-\midiVelocity 71 s1*1/96 <f,, c, d,>1*13/240-\midiVelocity 78 s1*3/640 <f,, c,>1*37/640-\midiVelocity 71
  s1*1/192 d,1*37/640-\midiVelocity 71 s1*1/192 d,1*37/640-\midiVelocity 71 s1*1/192 <f,, c,>1*223/1920-\midiVelocity 78
  s1*1/96 c,1*37/320-\midiVelocity 71 s1*1/96 <f,, c,>1*223/1920-\midiVelocity 78 s1*1/96 c,1*37/320-\midiVelocity 71
  s1*1/96 <f,, c,>1*23/192-\midiVelocity 78
  s1*1/96 c,1*223/1920-\midiVelocity 71 s1*1/96 <f,, c, d,>1*43/384-\midiVelocity 78 s1*19/1920 d,1*223/1920-\midiVelocity 71
  s1*1/96 <f,, c, f,>1*37/160-\midiVelocity 78 s1*1/80 <c, f,>1*461/1920-\midiVelocity 78 s1*1/80 <bes,, f,>1*37/320-\midiVelocity 78
  s1*17/128 <bes,, f,>1*37/320-\midiVelocity 78 s1*127/960 <g,, d,>1*223/1920-\midiVelocity 78 s1*131/960 <g,, d,>1*223/1920-\midiVelocity 78
  s1*131/960 <g,, c,>1*461/1920-\midiVelocity 78
  s1*1/80 <g,, c,>1*461/1920-\midiVelocity 78 s1*1/80 <g,, c,>1*109/480-\midiVelocity 78 s1*1/80 f,1*461/1920-\midiVelocity 78
  s1*1/80 d,1*473/960-\midiVelocity 78
  s1*1/80 <g,, d,>1*23/96-\midiVelocity 78 s1*1/80 <g,, d,>1*223/1920-\midiVelocity 78 s1*131/960 <a,, e,>1*223/1920-\midiVelocity 78
  s1*127/960 f,1*461/1920-\midiVelocity 78 s1*1/80 <d,, d,>1*113/480-\midiVelocity 78 s1*1/80 <d,, a,, d,>1*9/80-\midiVelocity 78
  s1*19/1920 e,1*37/320-\midiVelocity 71 s1*1/96 <bes,, f,>1*151/640-\midiVelocity 78
  s1*1/80 <bes,, f,>1*43/384-\midiVelocity 78 s1*19/1920 f,1*223/1920-\midiVelocity 71 s1*1/96 g,,1*23/96-\midiVelocity 78
  s1*1/80 <g,, d,>1*223/1920-\midiVelocity 78 s1*131/960 <a,, e,>1*151/640-\midiVelocity 78
  s1*1/80 <a,, e,>1*37/320-\midiVelocity 78 s1*1/96 f,1*9/80-\midiVelocity 71 s1*19/1920 <d,, d,>1*113/480-\midiVelocity 78
  s1*1/80 <d,, a,, d,>1*67/640-\midiVelocity 78 s1*13/96 <d,, d,>1*461/1920-\midiVelocity 78
  s1*1/80 <d,, d,>1*37/160-\midiVelocity 78 s1*1/80 <d,, d,>1*11/30-\midiVelocity 78 s1*1/80 <c,, c,>1*37/320-\midiVelocity 71
  s1*1/96 <d,, d,>1*937/1920-\midiVelocity 78
  s1*1/80 <d,, d,>1*7/120-\midiVelocity 78 s1*1/192 <d,, d,>1*37/640-\midiVelocity 71 s1*1/192 <c,, c,>1*37/320-\midiVelocity 71
  s1*1/96 <d,, d,>1*223/1920-\midiVelocity 78 s1*1/96 <f,, f,>1*37/320-\midiVelocity 71 s1*1/96 g,,1*31/64-\midiVelocity 78
  s1*1/80 <d,, d,>1*703/1920-\midiVelocity 78 s1*1/80 <c,, c,>1*37/320-\midiVelocity 71 s1*1/96 <d,, d,>1*469/1920-\midiVelocity 78
  s1*1/80 <c,, c,>1*461/1920-\midiVelocity 78 s1*1/80 <a,,, a,,>1*139/192-\midiVelocity 78
  s1*509/1920 <d,, d,>1*703/1920-\midiVelocity 78 s1*1/80 <c,, c,>1*37/320-\midiVelocity 71 s1*1/96 <d,, d,>1*469/960-\midiVelocity 78
  s1*43/320 <c,, c,>1*37/320-\midiVelocity 71 s1*1/96 <d,, d,>1*223/1920-\midiVelocity 78 s1*1/96 <f,, f,>1*43/384-\midiVelocity 71
  s1*19/1920 g,,1*913/1920-\midiVelocity 78
  s1*1/80 a,,1*469/960-\midiVelocity 78 s1*1/80 <e,, e,>1*159/320-\midiVelocity 78
  s1*1/80 <f,, f,>1*937/1920-\midiVelocity 78 s1*1/80 <f,, f,>1*221/640-\midiVelocity 78
  s1*133/960 <bes,,,-\midiVelocity 78 bes,,-\midiVelocity 78 f,-\midiVelocity 77 bes,-\midiVelocity 77>1*469/960 s1*1/80 <c,,-\midiVelocity 78 c,-\midiVelocity 78 g,-\midiVelocity 77 c-\midiVelocity 77>1*63/128
  s1*1/80 <d,,-\midiVelocity 78 d,-\midiVelocity 78 f,-\midiVelocity 77 a,-\midiVelocity 77>1*473/960 s1*1/80 <d,,-\midiVelocity 78 d,-\midiVelocity 78 f,-\midiVelocity 77 a,-\midiVelocity 77>1*37/320
}

trombonesPlaybackTwo = \fixed c' {
  s1*2537/640 d,1*223/1920-\midiVelocity 79
  s1*1/96 d,1*37/640-\midiVelocity 72 s1*1/192 d,1*21/320-\midiVelocity 72
  s1*4159/320 e,1*223/1920-\midiVelocity 78 s1*51/80 f,1*37/320-\midiVelocity 78
  s1*127/960 f,1*223/1920-\midiVelocity 78 s1*77/120 e,1*37/320-\midiVelocity 78
  s1*263/1920 e,1*37/320-\midiVelocity 78
  s1*731/640 f,1*9/80-\midiVelocity 78 s1*253/1920 f,1*37/320-\midiVelocity 78 s1*17/128 f,1*193/1920-\midiVelocity 78
  s1*259/1920 f,1*223/1920-\midiVelocity 78 s1*739/1920 f,1*43/384-\midiVelocity 78 s1*131/960 f,1*37/320-\midiVelocity 78
  s1*127/960 f,1*223/1920-\midiVelocity 78 s1*131/960 f,1*37/320-\midiVelocity 78 s1*263/1920 f,1*43/384-\midiVelocity 78
  s1*131/960 f,1*37/320-\midiVelocity 78
  s1*1849/640 bes,,1*113/480-\midiVelocity 79
  s1*1/80 bes,,1*151/640-\midiVelocity 79 s1*1/80 d,1*97/384-\midiVelocity 79 <g,, d,>1*461/1920-\midiVelocity 79 s1*1/80 a,,1*113/480-\midiVelocity 79
  s1*1/80 a,,1*437/1920-\midiVelocity 79 s1*253/640 e,1*223/1920-\midiVelocity 71 s1*1/96 bes,,1*23/96-\midiVelocity 79
  s1*1/80 bes,,1*461/1920-\midiVelocity 79
  s1*41519/960 <a,, e,>1*223/1920-\midiVelocity 78 s1*131/960 <bes,, f,>1*37/320-\midiVelocity 78
  s1*263/1920 <bes,, f,>1*37/320-\midiVelocity 78
  s1*1709/1920 <a,, e,>1*37/320-\midiVelocity 78 s1*12229/960
}

trombonesPlaybackThree = \fixed c' {
  s1*10163/384 g,,1*461/1920-\midiVelocity 79 s1*9499/160
}

tubasPlayback = \fixed c' {
  s1*881/1920 d,,1*461/1920-\midiVelocity 86 s1*1/80 d,,1*37/320-\midiVelocity 86 s1*1/96 c,,1*37/320-\midiVelocity 79
  s1*1/96 d,,1*31/64-\midiVelocity 86
  s1*133/960 c,,1*223/1920-\midiVelocity 79 s1*1/96 d,,1*23/192-\midiVelocity 86 s1*1/96 f,,1*37/320-\midiVelocity 79
  s1*1/96 g,,1*457/960-\midiVelocity 86
  s1*1/80 d,,1*703/1920-\midiVelocity 86 s1*1/80 c,,1*37/320-\midiVelocity 79 s1*1/96 d,,1*461/1920-\midiVelocity 86
  s1*1/80 c,,1*461/1920-\midiVelocity 86 s1*1/80 a,,,1*143/192-\midiVelocity 86
  s1*97/384 d,,1*703/1920-\midiVelocity 86 s1*1/80 c,,1*37/320-\midiVelocity 79 s1*1/96 d,,1*31/64-\midiVelocity 86
  s1*1/80 d,,1*37/320-\midiVelocity 86 s1*1/96 c,,1*9/80-\midiVelocity 79 s1*19/1920 d,,1*37/320-\midiVelocity 86
  s1*1/96 f,,1*37/320-\midiVelocity 79 s1*1/96 g,,1*457/960-\midiVelocity 86
  s1*1/80 <a,,, a,,>1*953/1920-\midiVelocity 86 s1*1/80 e,,1*473/960-\midiVelocity 86
  s1*1/80 f,,1*1891/1920-\midiVelocity 86
  s1*1/80 bes,,,1*937/1920-\midiVelocity 86 s1*1/80 c,,1*31/64-\midiVelocity 86
  s1*1/80 d,,1*937/1920-\midiVelocity 86 s1*1/80 d,,1*9/80-\midiVelocity 86
  s1*73/192 f,,1*493/1920-\midiVelocity 86 s1*1/80 f,,1*151/640-\midiVelocity 86 s1*1/80 f,,1*113/480-\midiVelocity 86
  s1*1/80 f,,1*151/640-\midiVelocity 86 s1*1/80 f,,1*461/1920-\midiVelocity 86 s1*1/80 f,,1*151/640-\midiVelocity 86
  s1*1/80 f,,1*113/480-\midiVelocity 86
  s1*1/80 f,,1*461/1920-\midiVelocity 86 s1*1/80 f,,1*89/384-\midiVelocity 86 s1*1/80 f,,1*461/1920-\midiVelocity 86
  s1*1/80 f,,1*23/96-\midiVelocity 86
  s1*1/80 f,,1*151/640-\midiVelocity 86 s1*1/80 f,,1*461/1920-\midiVelocity 86 s1*1/80 f,,1*461/1920-\midiVelocity 86
  s1*1/80 bes,,,1*23/96-\midiVelocity 86
  s1*1/80 bes,,,1*151/640-\midiVelocity 86 s1*1/80 g,,,1*151/640-\midiVelocity 86 s1*1/80 g,,,1*5/48-\midiVelocity 86
  s1*13/96 g,,,1*223/1920-\midiVelocity 86
  s1*131/960 g,,,1*223/1920-\midiVelocity 86 s1*131/960 g,,,1*37/320-\midiVelocity 86 s1*263/1920 a,,,1*37/320-\midiVelocity 86
  s1*263/1920 bes,,,1*37/320-\midiVelocity 86
  s1*127/960 bes,,,1*223/1920-\midiVelocity 86 s1*131/960 g,,,1*9/80-\midiVelocity 86 s1*87/640 g,,,1*89/384-\midiVelocity 86
  s1*1/80 a,,,1*113/480-\midiVelocity 86
  s1*1/80 a,,,1*151/640-\midiVelocity 86 s1*1/80 d,,1*461/1920-\midiVelocity 86 s1*1/80 d,,1*461/1920-\midiVelocity 86
  s1*1/80 bes,,,1*113/480-\midiVelocity 86
  s1*1/80 bes,,,1*461/1920-\midiVelocity 86 s1*1/80 g,,,1*461/1920-\midiVelocity 86 s1*1/80 g,,,1*461/1920-\midiVelocity 86
  s1*1/80 a,,,1*461/1920-\midiVelocity 86
  s1*1/80 a,,,1*23/96-\midiVelocity 86 s1*1/80 d,,1*151/640-\midiVelocity 86 s1*1/80 d,,1*461/1920-\midiVelocity 86
  s1*331/640 f,,,1*89/384-\midiVelocity 86 s1*1/80 f,,,1*151/640-\midiVelocity 86 s1*1/80 f,,,1*107/480-\midiVelocity 86
  s1*1/80 f,,,1*461/1920-\midiVelocity 86 s1*1/80 f,,,1*151/640-\midiVelocity 86 s1*1/80 f,,,1*151/640-\midiVelocity 86
  s1*1/80 f,,,1*113/480-\midiVelocity 86
  s1*1/80 f,,,1*461/1920-\midiVelocity 86 s1*1/80 f,,,1*461/1920-\midiVelocity 86 s1*1/80 f,,,1*151/640-\midiVelocity 86
  s1*1/80 f,,,1*23/96-\midiVelocity 86
  s1*1/80 f,,,1*461/1920-\midiVelocity 86 s1*1/80 f,,,1*461/1920-\midiVelocity 86 s1*1/80 f,,,1*461/1920-\midiVelocity 86
  s1*1/80 bes,,,1*113/480-\midiVelocity 86
  s1*1/80 bes,,,1*151/640-\midiVelocity 86 s1*1/80 g,,,1*151/640-\midiVelocity 86 s1*1/80 g,,,1*151/640-\midiVelocity 86
  s1*1/80 g,,,1*23/96-\midiVelocity 86
  s1*1/80 g,,,1*89/384-\midiVelocity 86 s1*1/80 g,,,1*461/1920-\midiVelocity 86 s1*1/80 a,,,1*461/1920-\midiVelocity 86
  s1*1/80 bes,,,1*113/480-\midiVelocity 86
  s1*1/80 bes,,,1*151/640-\midiVelocity 86 s1*1/80 g,,,1*461/1920-\midiVelocity 86 s1*1/80 g,,,1*461/1920-\midiVelocity 86
  s1*1/80 a,,,1*113/480-\midiVelocity 86
  s1*1/80 a,,,1*437/1920-\midiVelocity 86 s1*1/80 d,,1*469/1920-\midiVelocity 86 s1*1/80 d,,1*461/1920-\midiVelocity 86
  s1*1/80 bes,,,1*23/96-\midiVelocity 86
  s1*1/80 bes,,,1*461/1920-\midiVelocity 86 s1*1/80 g,,,1*151/640-\midiVelocity 86 s1*1/80 g,,,1*151/640-\midiVelocity 86
  s1*1/80 a,,,1*113/480-\midiVelocity 86
  s1*1/80 a,,,1*159/640-\midiVelocity 86 s1*1/80 d,,1*9/80-\midiVelocity 86 s1*253/1920 d,,1*37/320-\midiVelocity 86
  s1*17/128 d,,1*43/384-\midiVelocity 86
  s1*253/1920 d,,1*223/1920-\midiVelocity 86 s1*127/960 d,,1*229/640-\midiVelocity 86 s1*1/80 c,,1*43/384-\midiVelocity 79
  s1*19/1920 d,,1*469/960-\midiVelocity 86
  s1*283/1920 c,,1*37/320-\midiVelocity 79 s1*1/96 d,,1*37/320-\midiVelocity 86 s1*1/96 f,,1*223/1920-\midiVelocity 79
  s1*1/96 g,,1*937/1920-\midiVelocity 86
  s1*1/80 d,,1*229/640-\midiVelocity 86 s1*1/80 c,,1*9/80-\midiVelocity 79 s1*19/1920 d,,1*23/96-\midiVelocity 86
  s1*1/80 c,,1*461/1920-\midiVelocity 86 s1*1/80 a,,,1*9/80-\midiVelocity 86 s1*19/1920 a,,,1*139/384-\midiVelocity 79
  s1*1/80 a,,,1*929/1920-\midiVelocity 86
  s1*1/80 d,,1*139/384-\midiVelocity 86 s1*1/80 c,,1*9/80-\midiVelocity 79 s1*19/1920 d,,1*953/1920-\midiVelocity 86
  s1*1/80 d,,1*223/1920-\midiVelocity 86 s1*1/96 c,,1*43/384-\midiVelocity 79 s1*19/1920 d,,1*37/320-\midiVelocity 86
  s1*1/96 f,,1*223/1920-\midiVelocity 79 s1*1/96 <g,,, g,,>1*937/1920-\midiVelocity 86
  s1*1/80 <a,,, a,,>1*469/960-\midiVelocity 86 s1*1/80 <e,,, e,,>1*929/1920-\midiVelocity 86
  s1*1/80 <f,,, f,,>1*1423/1920-\midiVelocity 86
  s1*25/96 <bes,,, bes,,>1*31/64-\midiVelocity 86 s1*1/80 <c,, c,>1*937/1920-\midiVelocity 86
  s1*1/80 d,,1*151/640-\midiVelocity 86 s1*1/80 d,,1*151/640-\midiVelocity 86 s1*1/80 d,,1*37/1920-\midiVelocity 86
  s1*1/640 d,,1*37/320-\midiVelocity 86
  s1*707/1920 d,,1*325/384-\midiVelocity 86
  s1*1/80 c,,1*37/320-\midiVelocity 79 s1*1/96 d,,1*461/1920-\midiVelocity 86 s1*1/80 f,,,1*469/1920-\midiVelocity 86
  s1*1/80 g,,,1*37/160-\midiVelocity 86
  s1*1/80 f,,,1*223/1920-\midiVelocity 86 s1*1/96 c,,1*37/320-\midiVelocity 79 s1*1/96 d,,1*1891/1920-\midiVelocity 86
  s1*1/80 d,,1*473/960-\midiVelocity 86 s1*1/80 c,,1*23/96-\midiVelocity 86
  s1*1/80 a,,,1*223/1920-\midiVelocity 86 s1*1/96 c,,1*37/320-\midiVelocity 79 s1*1/96 d,,1*89/240-\midiVelocity 86
  s1*63/128 c,,1*23/192-\midiVelocity 79 s1*1/96 d,,1*469/1920-\midiVelocity 86 s1*1/80 f,,,1*461/1920-\midiVelocity 86
  s1*1/80 g,,,1*461/1920-\midiVelocity 86
  s1*1/80 f,,,1*23/192-\midiVelocity 86 s1*1/96 c,,1*43/384-\midiVelocity 79 s1*19/1920 g,,1*457/960-\midiVelocity 86
  s1*1/80 a,,1*937/1920-\midiVelocity 86
  s1*1/80 d,,1*1891/1920-\midiVelocity 86
  s1*1/80 d,,1*461/960-\midiVelocity 86
  s1*743/1920 c,,1*43/384-\midiVelocity 79 s1*19/1920 d,,1*461/1920-\midiVelocity 86 s1*1/80 f,,,1*461/1920-\midiVelocity 86
  s1*1/80 g,,,1*23/96-\midiVelocity 86
  s1*1/80 f,,,1*223/1920-\midiVelocity 86 s1*1/96 c,,1*37/320-\midiVelocity 79 s1*1/96 d,,1*139/384-\midiVelocity 86
  s1*307/480 d,,1*31/64-\midiVelocity 86 s1*1/80 c,,1*113/480-\midiVelocity 86
  s1*1/80 a,,,1*223/1920-\midiVelocity 86 s1*1/96 c,,1*43/384-\midiVelocity 79 s1*19/1920 d,,1*139/384-\midiVelocity 86
  s1*497/960 c,,1*37/320-\midiVelocity 79 s1*1/96 d,,1*461/1920-\midiVelocity 86 s1*1/80 f,,1*461/1920-\midiVelocity 86
  s1*1/80 g,,1*151/640-\midiVelocity 86
  s1*1/80 f,,1*37/320-\midiVelocity 86 s1*1/96 c,,1*37/320-\midiVelocity 79 s1*1/96 g,,1*151/320-\midiVelocity 86
  s1*1/80 a,,1*937/1920-\midiVelocity 86
  s1*1/80 d,,1*1907/1920-\midiVelocity 86
  s1*1/80 f,,,1*223/1920-\midiVelocity 86 s1*131/960 f,,,1*151/640-\midiVelocity 86 s1*1/80 f,,,1*37/320-\midiVelocity 86
  s1*249/640 f,,,1*223/1920-\midiVelocity 86
  s1*1717/1920 f,,,1*37/320-\midiVelocity 86 s1*731/1920 f,,,1*37/320-\midiVelocity 86
  s1*739/1920 f,,,1*223/1920-\midiVelocity 86 s1*739/1920 bes,,,1*37/320-\midiVelocity 86
  s1*187/480 g,,,1*37/320-\midiVelocity 86 s1*249/640 g,,,1*31/320-\midiVelocity 86
  s1*727/1920 c,,1*77/640-\midiVelocity 86 s1*763/1920 bes,,,1*37/320-\midiVelocity 86
  s1*187/480 g,,,1*23/192-\midiVelocity 86 s1*151/384 a,,,1*223/1920-\midiVelocity 86
  s1*13659/640 bes,,,1*469/960-\midiVelocity 83 s1*1/80 c,,1*63/128-\midiVelocity 83
  s1*1/80 d,,1*473/960-\midiVelocity 83 s1*1/80 d,,1*37/320-\midiVelocity 83
}

clarinetsPlaybackOne = \fixed c' {
  s1*35221/1920 d'1*37/320-\midiVelocity 81 s1*1/96 d'1*473/960-\midiVelocity 88
  s1*133/960 c'1*223/1920-\midiVelocity 81 s1*1/96 c'1*37/320-\midiVelocity 88 s1*131/960 d'1*223/1920-\midiVelocity 88
  s1*1/96 c'1*43/384-\midiVelocity 81 s1*19/1920 d'1*461/1920-\midiVelocity 88
  s1*331/640 c'1*9/80-\midiVelocity 88 s1*253/1920 c'1*37/320-\midiVelocity 88 s1*17/128 c'1*193/1920-\midiVelocity 88
  s1*259/1920 c'1*223/1920-\midiVelocity 88 s1*131/960 c'1*703/960-\midiVelocity 88
  s1*3289/1920 c'1*37/640-\midiVelocity 81 s1*1/192 f'1*229/640-\midiVelocity 88
  s1*1/80 d'1*37/320-\midiVelocity 81 s1*1/96 g'1*31/64-\midiVelocity 88
  s1*133/960 g'1*37/640-\midiVelocity 81 s1*1/192 a'1*37/640-\midiVelocity 81 s1*1/192 g'1*89/384-\midiVelocity 88
  s1*1/80 d'1*461/1920-\midiVelocity 88 s1*1/80 c'1*461/1920-\midiVelocity 88
  s1*2423/1920 d'1*79/480-\midiVelocity 88 s1*1/80 c'1*37/640-\midiVelocity 81 s1*1/192 d'1*159/320-\midiVelocity 88
  s1*331/640 d'1*31/64-\midiVelocity 88 s1*1/80 d'1*37/320-\midiVelocity 88
  s1*1/96 d'1*13/240-\midiVelocity 81 s1*3/640 e'1*37/640-\midiVelocity 81 s1*1/192 d'1*7/120-\midiVelocity 88
  s1*1/192 c'1*13/240-\midiVelocity 81 s1*13/192 c'1*133/1920-\midiVelocity 81 s1*1/160 d'1*1867/1920-\midiVelocity 88
  s1*1/80 d'1*43/384-\midiVelocity 88 s1*19/1920 d'1*9/80-\midiVelocity 81 s1*19/1920 d'1*37/320-\midiVelocity 88
  s1*1/96 c'1*43/384-\midiVelocity 81
  s1*1401/80 d'1*9/80-\midiVelocity 88 s1*19/1920 c'1*37/640-\midiVelocity 81 s1*1/192 d'1*37/640-\midiVelocity 81
  s1*1/192 f'1*43/384-\midiVelocity 88 s1*19/1920 g'1*9/80-\midiVelocity 81 s1*19/1920 d'1*139/384-\midiVelocity 88
  s1*1/80 c'1*43/384-\midiVelocity 81 s1*19/1920 d'1*461/1920-\midiVelocity 88 s1*1/80 f'1*461/1920-\midiVelocity 88
  s1*1/80 g'1*23/96-\midiVelocity 88
  s1*1/80 f'1*223/1920-\midiVelocity 88 s1*1/96 c'1*37/320-\midiVelocity 81 s1*1/96 d'1*9/80-\midiVelocity 88
  s1*19/1920 c'1*37/640-\midiVelocity 81 s1*1/192 d'1*37/640-\midiVelocity 81 s1*1/192 c'1*37/320-\midiVelocity 88
  s1*363/320 c'1*113/480-\midiVelocity 88
  s1*89/640 c'1*43/384-\midiVelocity 81 s1*19/1920 d'1*223/1920-\midiVelocity 88 s1*1/96 c'1*13/240-\midiVelocity 81
  s1*3/640 d'1*37/640-\midiVelocity 81 s1*1/192 f'1*37/320-\midiVelocity 88 s1*1/96 g'1*223/1920-\midiVelocity 81
  s1*1/96 d'1*703/1920-\midiVelocity 88
  s1*1/80 c'1*37/320-\midiVelocity 81 s1*1/96 d'1*461/1920-\midiVelocity 88 s1*1/80 f'1*461/1920-\midiVelocity 88
  s1*1/80 g'1*151/640-\midiVelocity 88
  s1*1/80 f'1*37/320-\midiVelocity 88 s1*1/96 c'1*37/320-\midiVelocity 81 s1*1/96 g'1*151/320-\midiVelocity 88
  s1*1/80 a'1*937/1920-\midiVelocity 88
  s1*1/80 d'1*1907/1920-\midiVelocity 88
  s1*1/80 f'1*37/640-\midiVelocity 88 s1*1/192 d'1*223/1920-\midiVelocity 81 s1*1/96 d'1*37/640-\midiVelocity 81
  s1*1/192 f'1*139/384-\midiVelocity 88
  s1*1/80 d'1*223/1920-\midiVelocity 81 s1*1/96 f'1*37/320-\midiVelocity 88 s1*1/96 d'1*37/320-\midiVelocity 81
  s1*1/96 f'1*17/96-\midiVelocity 88 s1*1/80 d'1*37/640-\midiVelocity 81 s1*1/192 c'1*473/960-\midiVelocity 88
  s1*29/384 c'1*37/640-\midiVelocity 81
  s1*181/240 d'1*9/80-\midiVelocity 81 s1*19/1920 f'1*37/320-\midiVelocity 88 s1*1/96 d'1*37/320-\midiVelocity 81
  s1*1/96 c'1*461/1920-\midiVelocity 88 s1*1/80 f'1*13/240-\midiVelocity 88 s1*3/640 g'1*7/120-\midiVelocity 81
  s1*1/192 a'1*37/640-\midiVelocity 81 s1*1/192 <c' c''>1*37/640-\midiVelocity 81 s1*1/192 f'1*703/1920-\midiVelocity 88
  s1*1/80 <d' d''>1*223/1920-\midiVelocity 81 s1*1/96 g'1*63/128-\midiVelocity 88 s1*1/80 g'1*31/320-\midiVelocity 88
  s1*1/120 g'1*13/240-\midiVelocity 81 s1*3/640 a'1*7/120-\midiVelocity 81 s1*1/192 g'1*37/640-\midiVelocity 88
  s1*1/192 f'1*13/240-\midiVelocity 81 s1*3/640 d'1*37/640-\midiVelocity 81 s1*1/192 f'1*37/640-\midiVelocity 81
  s1*1/192 d'1*469/1920-\midiVelocity 88 s1*1/80 c'1*159/640-\midiVelocity 88
  s1*1163/1920 a'1*149/1920-\midiVelocity 81 s1*13/1920 <c' c''>1*5/128-\midiVelocity 81 s1*1/320 a'1*41/960-\midiVelocity 81
  s1*7/1920 g'1*37/640-\midiVelocity 88 s1*1/192 f'1*37/640-\midiVelocity 81 s1*1/192 g'1*37/640-\midiVelocity 81
  s1*1/192 f'1*37/640-\midiVelocity 81 s1*1/192 f'1*27/128-\midiVelocity 88
  s1*1/80 d'1*43/384-\midiVelocity 88 s1*7/96 c'1*37/640-\midiVelocity 81 s1*1/192 d'1*473/960-\midiVelocity 88
  s1*133/960 f'1*7/128-\midiVelocity 81 s1*3/640 g'1*37/640-\midiVelocity 81 s1*1/192 a'1*37/640-\midiVelocity 88
  s1*1/192 <c' c''>1*37/640-\midiVelocity 81 s1*1/192 <d' d''>1*37/640-\midiVelocity 81 s1*1/192 f'1*7/120-\midiVelocity 81
  s1*1/192 g'1*63/128-\midiVelocity 88
  s1*43/320 g'1*7/120-\midiVelocity 81 s1*1/192 a'1*37/640-\midiVelocity 81 s1*1/192 g'1*13/480-\midiVelocity 88
  s1*1/480 f'1*7/120-\midiVelocity 81 s1*1/192 <d' d''>1*37/640-\midiVelocity 81 s1*1/192 <c' c''>1*37/640-\midiVelocity 81
  s1*1/192 <d' d''>1*159/320-\midiVelocity 81 s1*1/80 <d' d''>1*113/640-\midiVelocity 88
  s1*1/80 f'1*37/640-\midiVelocity 81 s1*1/192 g'1*7/120-\midiVelocity 88 s1*1/192 a'1*37/640-\midiVelocity 81
  s1*1/192 <c' c''>1*37/640-\midiVelocity 81 s1*1/192 f'1*37/640-\midiVelocity 81 s1*1/192 f'1*223/1920-\midiVelocity 88
  s1*1/96 <d' d''>1*37/320-\midiVelocity 81 s1*1/96 f'1*461/1920-\midiVelocity 88 s1*1/80 f'1*37/320-\midiVelocity 88
  s1*1/96 <d' d''>1*223/1920-\midiVelocity 81 s1*1/96 f'1*23/96-\midiVelocity 88 s1*1/80 f'1*83/480-\midiVelocity 88
  s1*1/80 <d' d''>1*13/240-\midiVelocity 81 s1*3/640 <c' c''>1*139/384-\midiVelocity 88
  s1*89/640 a'1*13/240-\midiVelocity 88 s1*3/640 <c' c''>1*37/640-\midiVelocity 81 s1*1/192 a'1*37/640-\midiVelocity 81
  s1*1/192 g'1*37/640-\midiVelocity 81 s1*1/192 a'1*17/96-\midiVelocity 88 s1*1/80 g'1*37/640-\midiVelocity 81
  s1*1/192 f'1*237/640-\midiVelocity 88
  s1*1/80 d'1*223/1920-\midiVelocity 81 s1*1/96 f'1*43/384-\midiVelocity 88 s1*19/1920 d'1*223/1920-\midiVelocity 81
  s1*1/96 c'1*37/160-\midiVelocity 88 s1*97/480 c'1*37/640-\midiVelocity 81 s1*1/192 f'1*139/384-\midiVelocity 88
  s1*1/80 d'1*43/384-\midiVelocity 81 s1*19/1920 g'1*473/960-\midiVelocity 88
  s1*133/960 g'1*7/120-\midiVelocity 81 s1*1/192 a'1*37/640-\midiVelocity 81 s1*1/192 g'1*37/640-\midiVelocity 88
  s1*1/192 f'1*37/640-\midiVelocity 81 s1*1/192 d'1*37/640-\midiVelocity 81 s1*1/192 f'1*7/120-\midiVelocity 81
  s1*1/192 d'1*109/480-\midiVelocity 88 s1*1/80 c'1*461/1920-\midiVelocity 88
  s1*1357/1920 c'1*37/640-\midiVelocity 81
  s1*47/30 c'1*13/240-\midiVelocity 81 s1*3/640 d'1*37/640-\midiVelocity 81 s1*1/192 <c' f'>1*7/120-\midiVelocity 81
  s1*1/192 <d' g'>1*63/128-\midiVelocity 88
  s1*259/1920 <d' g'>1*37/640-\midiVelocity 81 s1*1/192 <f' a'>1*37/640-\midiVelocity 81 s1*1/192 <d' g'>1*37/640-\midiVelocity 88
  s1*1/192 <d' f'>1*37/640-\midiVelocity 81 s1*1/192 d'1*13/240-\midiVelocity 81 s1*3/640 c'1*7/120-\midiVelocity 81
  s1*1/192 d'1*913/1920-\midiVelocity 88 s1*1/80 d'1*929/1920-\midiVelocity 88
  s1*1/80 d'1*223/1920-\midiVelocity 88 s1*1/96 d'1*37/320-\midiVelocity 81 s1*1/96 d'1*223/1920-\midiVelocity 88
  s1*1/96 c'1*37/320-\midiVelocity 81
  s1*51/80 f'1*37/640-\midiVelocity 81 s1*1/192 g'1*37/640-\midiVelocity 81 s1*1/192 a'1*223/1920-\midiVelocity 88
  s1*1/96 f'1*37/320-\midiVelocity 81 s1*1/96 g'1*31/64-\midiVelocity 88
  s1*1/80 d'1*37/320-\midiVelocity 88 s1*1/96 <d' d''>1*37/640-\midiVelocity 81 s1*1/192 <d' d''>1*37/640-\midiVelocity 81
  s1*1/192 <d' d''>1*223/1920-\midiVelocity 88 s1*1/96 f'1*37/320-\midiVelocity 81 s1*1/96 <d' d''>1*237/640-\midiVelocity 88
  s1*89/640 a'1*43/384-\midiVelocity 88 s1*19/1920 a'1*37/640-\midiVelocity 81 s1*1/192 a'1*7/120-\midiVelocity 81
  s1*1/192 <c' g'>1*43/384-\midiVelocity 88 s1*19/1920 <c' g'>1*109/480-\midiVelocity 81
  s1*1/80 <d' a' d''>1*7/120-\midiVelocity 81 s1*1/192 <d' a' d''>1*37/640-\midiVelocity 81 s1*1/192 <d' a' d''>1*37/320-\midiVelocity 88
  s1*101/384 <d' a' d''>1*37/640-\midiVelocity 81 s1*1/192 <d' a' d''>1*37/640-\midiVelocity 81 s1*1/192 <d' a' d''>1*223/1920-\midiVelocity 88
  s1*101/384 <d' a' d''>1*13/240-\midiVelocity 81 s1*3/640 <d' a' d''>1*37/640-\midiVelocity 81 s1*1/192 <d' a' d''>1*37/320-\midiVelocity 88
  s1*497/1920 <d' f'>1*37/640-\midiVelocity 81 s1*1/192 <d' f'>1*37/640-\midiVelocity 81 s1*1/192 <d' f'>1*223/1920-\midiVelocity 88
  s1*1/96 <d' a'>1*43/384-\midiVelocity 81 s1*19/1920 <d' g'>1*913/1920-\midiVelocity 88
  s1*1/80 <c' e' e''>1*469/960-\midiVelocity 88 s1*1/80 b'1*159/320-\midiVelocity 88
  s1*1/80 <c' c''>1*937/1920-\midiVelocity 88 s1*1/80 c'1*221/640-\midiVelocity 88
  s1*509/1920 <f-\midiVelocity 73 d'-\midiVelocity 81 f'-\midiVelocity 81>1*37/640 s1*1/192 <f-\midiVelocity 73 d'-\midiVelocity 81 f'-\midiVelocity 81>1*13/240 s1*3/640 <f-\midiVelocity 80 d'-\midiVelocity 88 f'-\midiVelocity 88>1*37/320
  s1*101/384 <g-\midiVelocity 73 d'-\midiVelocity 81 g'-\midiVelocity 81>1*37/640 s1*1/192 <g-\midiVelocity 73 d'-\midiVelocity 81 g'-\midiVelocity 81>1*7/120 s1*1/192 <g-\midiVelocity 80 d'-\midiVelocity 88 g'-\midiVelocity 88>1*37/320
  s1*131/960 <d-\midiVelocity 80 d'-\midiVelocity 88>1*223/1920 s1*1/96 <d-\midiVelocity 73 d'-\midiVelocity 81>1*37/640 s1*1/192 <d-\midiVelocity 73 d'-\midiVelocity 81>1*37/640
  s1*1/192 <d-\midiVelocity 80 d'-\midiVelocity 88>1*37/640 s1*1/192 <d-\midiVelocity 73 d'-\midiVelocity 81>1*7/120 s1*1/192 <d-\midiVelocity 73 d'-\midiVelocity 81>1*37/640
  s1*1/192 <d-\midiVelocity 73 d'-\midiVelocity 81>1*37/640 s1*1/192 <d' d''>1*37/320-\midiVelocity 88
}

clarinetsPlaybackTwo = \fixed c' {
  s1*72797/960 f'1*37/320-\midiVelocity 81 s1*2431/240
}

oboesPlayback = \fixed c' {
  s1*3383/40 <d' f'>1*37/640-\midiVelocity 70 s1*1/192 <d' f'>1*13/240-\midiVelocity 70 s1*3/640 <d' f'>1*37/320-\midiVelocity 77
  s1*101/384 <d' g'>1*37/640-\midiVelocity 70 s1*1/192 <d' g'>1*7/120-\midiVelocity 70 s1*1/192 <d' g'>1*37/320-\midiVelocity 77
  s1*131/960 <a d'>1*223/1920-\midiVelocity 77 s1*1/96 <a d'>1*37/640-\midiVelocity 70 s1*1/192 <a d'>1*37/640-\midiVelocity 70
  s1*1/192 <a d'>1*37/640-\midiVelocity 77 s1*1/192 <a d'>1*7/120-\midiVelocity 70 s1*1/192 <a d'>1*37/640-\midiVelocity 70
  s1*1/192 <a d'>1*37/640-\midiVelocity 70 s1*1/192 <d' d''>1*37/320-\midiVelocity 77
}

piccolosPlayback = \fixed c' {
  s1*3383/40 <f' f''>1*37/640-\midiVelocity 65 s1*1/192 <f' f''>1*13/240-\midiVelocity 65 s1*3/640 <f' f''>1*37/320-\midiVelocity 72
  s1*101/384 <g' g''>1*37/640-\midiVelocity 65 s1*1/192 <g' g''>1*7/120-\midiVelocity 65 s1*1/192 <g' g''>1*37/320-\midiVelocity 72
  s1*131/960 <d' d''>1*223/1920-\midiVelocity 72 s1*1/96 <d' d''>1*37/640-\midiVelocity 65 s1*1/192 <d' d''>1*37/640-\midiVelocity 65
  s1*1/192 <d' d''>1*37/640-\midiVelocity 72 s1*1/192 <d' d''>1*7/120-\midiVelocity 65 s1*1/192 <d' d''>1*37/640-\midiVelocity 65
  s1*1/192 <d' d''>1*37/640-\midiVelocity 65 s1*1/192 <d'' d'''>1*37/320-\midiVelocity 72
}

percussionPlayback = \drummode {
  s1*881/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*349/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*313/640 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*239/960 acousticsnare1*1/128-\midiVelocity 75 s1*227/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*923/1920 <marchsticks-\midiVelocity 56 bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*89/240 <bassdrum-\midiVelocity 85 acousticsnare-\midiVelocity 75>1*1/128 s1*53/960 <bassdrum-\midiVelocity 85 acousticsnare-\midiVelocity 75>1*1/128
  s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*191/384 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 acousticsnare1*1/128-\midiVelocity 75
  s1*107/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*73/640 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*61/960 acousticsnare1*1/128-\midiVelocity 81
  s1*223/960 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128 s1*89/240 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128
  s1*313/640 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*77/320 acousticsnare1*1/128-\midiVelocity 75 s1*227/1920 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128
  s1*923/1920 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128 s1*239/960 <acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75
  s1*227/1920 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81
  s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*73/640 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 81
  s1*73/640 acousticsnare1*1/128-\midiVelocity 75 s1*73/640 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*321/640 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75
  s1*49/960 acousticsnare1*1/128-\midiVelocity 81 s1*469/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*11/96 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81
  s1*77/320 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*73/640 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*931/1920 marchtimpani1*1/128-\midiVelocity 75
  s1*1603/640 bassdrum1*1/128-\midiVelocity 91
  s1*473/960 bassdrum1*1/128-\midiVelocity 91 s1*191/384 bassdrum1*1/128-\midiVelocity 91
  s1*473/960 bassdrum1*1/128-\midiVelocity 91 s1*461/960 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128
  s1*191/384 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128 s1*191/384 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128
  s1*473/960 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128 s1*931/1920 bassdrum1*1/128-\midiVelocity 91
  s1*461/1920 acousticsnare1*1/128-\midiVelocity 81 s1*77/320 bassdrum1*1/128-\midiVelocity 91 s1*47/192 acousticsnare1*1/128-\midiVelocity 81
  s1*47/192 bassdrum1*1/128-\midiVelocity 91
  s1*461/1920 acousticsnare1*1/128-\midiVelocity 81 s1*47/192 bassdrum1*1/128-\midiVelocity 91 s1*47/192 acousticsnare1*1/128-\midiVelocity 81
  s1*47/192 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128
  s1*47/192 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*469/1920 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128 s1*77/320 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*47/192 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128
  s1*159/320 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128 s1*227/960 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*77/320 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128
  s1*437/1920 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*47/192 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*77/320 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*77/320 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*461/1920 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*47/192 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*77/320 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*469/1920 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*19/160 sidestick1*1/128-\midiVelocity 46 s1*227/1920 <acousticbassdrum-\midiVelocity 89 sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*19/160 sidestick1*1/128-\midiVelocity 46 s1*227/1920 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 75>1*1/128 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <acousticbassdrum-\midiVelocity 89 sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*73/640 sidestick1*1/128-\midiVelocity 46 s1*227/1920 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*11/96 sidestick1*1/128-\midiVelocity 46
  s1*227/1920 <acousticbassdrum-\midiVelocity 89 sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*11/96 sidestick1*1/128-\midiVelocity 46 s1*227/1920 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*227/1920 sidestick1*1/128-\midiVelocity 46 s1*11/96 <acousticbassdrum-\midiVelocity 89 sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*227/1920 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 75>1*1/128 s1*11/320 acousticsnare1*1/128-\midiVelocity 75 s1*11/320 acousticsnare1*1/128-\midiVelocity 75
  s1*13/384 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*227/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*47/192 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*47/192 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*461/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*77/320 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*19/160 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75
  s1*107/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*461/1920 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*223/960 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128 s1*239/960 acousticsnare1*1/128-\midiVelocity 81
  s1*47/192 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81
  s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128
  s1*19/160 sidestick1*1/128-\midiVelocity 46 s1*73/640 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*227/1920 sidestick1*1/128-\midiVelocity 46
  s1*11/96 <acousticbassdrum-\midiVelocity 89 sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128
  s1*227/1920 sidestick1*1/128-\midiVelocity 46 s1*73/640 <sidestick-\midiVelocity 46 acousticsnare-\midiVelocity 81>1*1/128 s1*11/96 sidestick1*1/128-\midiVelocity 46
  s1*251/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*227/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*77/320 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*17/96 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*19/160 acousticsnare1*1/128-\midiVelocity 75
  s1*41/1920 acousticsnare1*1/128-\midiVelocity 75 s1*7/320 acousticsnare1*1/128-\midiVelocity 75 s1*5/192 acousticsnare1*1/128-\midiVelocity 75
  s1*41/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128 s1*29/80 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*49/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*947/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*41/640 acousticsnare1*1/128-\midiVelocity 75
  s1*469/1920 acousticsnare1*1/128-\midiVelocity 75 s1*19/160 <marchsticks-\midiVelocity 56 sidestick-\midiVelocity 55 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84 marchtimpani-\midiVelocity 75>1*1/128
  s1*227/1920 marchsticks1*1/128-\midiVelocity 52 s1*19/160 marchsticks1*1/128-\midiVelocity 52 s1*73/640 marchsticks1*1/128-\midiVelocity 52
  s1*227/1920 <marchsticks-\midiVelocity 52 acousticbassdrum-\midiVelocity 89 sidestick-\midiVelocity 52 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84 crashcymbalb-\midiVelocity 80>1*1/128 s1*11/96 marchsticks1*1/128-\midiVelocity 52 s1*73/640 marchsticks1*1/128-\midiVelocity 52
  s1*227/1920 <marchsticks-\midiVelocity 52 acousticsnare-\midiVelocity 75>1*1/128 s1*49/960 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 <marchsticks-\midiVelocity 52 acousticbassdrum-\midiVelocity 89 sidestick-\midiVelocity 52 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84 crashcymbalb-\midiVelocity 80>1*1/128
  s1*227/1920 marchsticks1*1/128-\midiVelocity 52 s1*227/1920 marchsticks1*1/128-\midiVelocity 52 s1*19/160 marchsticks1*1/128-\midiVelocity 52
  s1*227/1920 <marchsticks-\midiVelocity 52 acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84 crashcymbalb-\midiVelocity 80>1*1/128 s1*11/96 <marchsticks-\midiVelocity 52 acousticsnare-\midiVelocity 75>1*1/128 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*49/960 acousticsnare1*1/128-\midiVelocity 81 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*19/160 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81
  s1*227/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128 s1*11/30 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*33/640 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*481/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 <bassdrum-\midiVelocity 85 acousticsnare-\midiVelocity 75>1*1/128
  s1*461/1920 acousticsnare1*1/128-\midiVelocity 75 s1*19/160 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*473/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128 s1*47/192 <acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128 s1*77/320 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*73/640 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 81
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*17/96 acousticsnare1*1/128-\midiVelocity 75
  s1*11/96 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*159/320 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 81 s1*77/320 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 acousticsnare1*1/128-\midiVelocity 81
  s1*47/192 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*11/96 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 acousticsnare1*1/128-\midiVelocity 75
  s1*107/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*5/384 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*457/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*1269/640 <bassdrum-\midiVelocity 91 crashcymbalb-\midiVelocity 80>1*1/128 s1*19/160 marchsticks1*1/128-\midiVelocity 52 s1*227/1920 marchsticks1*1/128-\midiVelocity 52
  s1*73/640 marchsticks1*1/128-\midiVelocity 52 s1*19/160 marchsticks1*1/128-\midiVelocity 52
  s1*227/1920 <marchsticks-\midiVelocity 52 acousticsnare-\midiVelocity 75>1*1/128 s1*73/640 marchsticks1*1/128-\midiVelocity 52 s1*19/160 <marchsticks-\midiVelocity 52 acousticsnare-\midiVelocity 75>1*1/128
  s1*73/640 <marchsticks-\midiVelocity 52 bassdrum-\midiVelocity 91>1*1/128 s1*227/1920 <marchsticks-\midiVelocity 52 acousticsnare-\midiVelocity 75>1*1/128 s1*19/160 marchsticks1*1/128-\midiVelocity 52
  s1*227/1920 marchsticks1*1/128-\midiVelocity 52 s1*19/160 <marchsticks-\midiVelocity 52 acousticsnare-\midiVelocity 81>1*1/128
  s1*227/1920 <marchsticks-\midiVelocity 52 acousticsnare-\midiVelocity 75>1*1/128 s1*47/192 acousticsnare1*1/128-\midiVelocity 75 s1*227/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*239/960 sidestick1*1/128-\midiVelocity 53 s1*19/160 sidestick1*1/128-\midiVelocity 53 s1*227/1920 sidestick1*1/128-\midiVelocity 53
  s1*413/1920 sidestick1*1/128-\midiVelocity 53 s1*59/480 acousticsnare1*1/128-\midiVelocity 75 s1*47/384 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 53 acousticsnare-\midiVelocity 81>1*1/128
  s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*47/384 sidestick1*1/128-\midiVelocity 53 s1*47/192 <sidestick-\midiVelocity 53 acousticsnare-\midiVelocity 81>1*1/128
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*19/160 sidestick1*1/128-\midiVelocity 53 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*19/320 acousticsnare1*1/128-\midiVelocity 75 s1*73/640 bassdrum1*1/128-\midiVelocity 91 s1*19/160 <acousticsnare-\midiVelocity 75 crashcymbalb-\midiVelocity 74>1*1/128
  s1*17/48 acousticsnare1*1/128-\midiVelocity 81
  s1*227/1920 <acousticsnare-\midiVelocity 75 crashcymbalb-\midiVelocity 74>1*1/128 s1*11/30 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*11/30 acousticsnare1*1/128-\midiVelocity 75
  s1*11/96 acousticsnare1*1/128-\midiVelocity 81
  s1*473/960 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 53 acousticsnare-\midiVelocity 81>1*1/128 s1*11/96 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 81 s1*49/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*11/96 acousticsnare1*1/128-\midiVelocity 81
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*73/640 acousticsnare1*1/128-\midiVelocity 81 s1*77/320 acousticsnare1*1/128-\midiVelocity 81
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*89/240 acousticsnare1*1/128-\midiVelocity 81 s1*47/192 acousticsnare1*1/128-\midiVelocity 81 s1*11/96 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*77/320 acousticsnare1*1/128-\midiVelocity 75 s1*227/1920 acousticsnare1*1/128-\midiVelocity 81 s1*47/192 acousticsnare1*1/128-\midiVelocity 81
  s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 acousticsnare1*1/128-\midiVelocity 81
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*77/320 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 acousticsnare1*1/128-\midiVelocity 81
  s1*77/320 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*11/30 acousticsnare1*1/128-\midiVelocity 75
  s1*47/192 acousticsnare1*1/128-\midiVelocity 75 s1*227/1920 acousticsnare1*1/128-\midiVelocity 81 s1*47/192 acousticsnare1*1/128-\midiVelocity 81
  s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*469/1920 acousticsnare1*1/128-\midiVelocity 75 s1*19/160 acousticsnare1*1/128-\midiVelocity 81
  s1*77/320 acousticsnare1*1/128-\midiVelocity 81 s1*469/1920 acousticsnare1*1/128-\midiVelocity 81 s1*17/48 acousticsnare1*1/128-\midiVelocity 75
  s1*77/320 acousticsnare1*1/128-\midiVelocity 75 s1*73/640 acousticsnare1*1/128-\midiVelocity 81 s1*47/192 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 crashcymbalb-\midiVelocity 80>1*1/128
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*47/128 acousticsnare1*1/128-\midiVelocity 81
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*227/1920 acousticsnare1*1/128-\midiVelocity 81 s1*19/160 acousticsnare1*1/128-\midiVelocity 75
  s1*227/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*413/960 sidestick1*1/128-\midiVelocity 46 s1*53/960 bassdrum1*1/128-\midiVelocity 91
  s1*47/192 sidestick1*1/128-\midiVelocity 46 s1*469/1920 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128 s1*713/1920 sidestick1*1/128-\midiVelocity 46
  s1*53/960 sidestick1*1/128-\midiVelocity 46 s1*53/960 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128
  s1*191/384 <bassdrum-\midiVelocity 91 sidestick-\midiVelocity 46>1*1/128 s1*469/960 bassdrum1*1/128-\midiVelocity 91
  s1*473/960 bassdrum1*1/128-\midiVelocity 91 s1*947/1920 bassdrum1*1/128-\midiVelocity 91
  s1*191/384 bassdrum1*1/128-\midiVelocity 91 s1*159/320 bassdrum1*1/128-\midiVelocity 91
  s1*449/960 bassdrum1*1/128-\midiVelocity 91 s1*979/1920 bassdrum1*1/128-\midiVelocity 91
  s1*191/384 bassdrum1*1/128-\midiVelocity 91 s1*97/192 bassdrum1*1/128-\midiVelocity 91
  s1*89/192 bassdrum1*1/128-\midiVelocity 91 s1*191/384 bassdrum1*1/128-\midiVelocity 91
  s1*947/1920 bassdrum1*1/128-\midiVelocity 91 s1*159/320 bassdrum1*1/128-\midiVelocity 91
  s1*147/320 bassdrum1*1/128-\midiVelocity 85 s1*321/640 bassdrum1*1/128-\midiVelocity 91
  s1*159/320 <marchsticks-\midiVelocity 56 bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*47/192 <marchsticks-\midiVelocity 56 acousticsnare-\midiVelocity 81>1*1/128 s1*47/192 <marchsticks-\midiVelocity 56 bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*47/192 <marchsticks-\midiVelocity 56 acousticsnare-\midiVelocity 81>1*1/128 s1*469/1920 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 tambourine-\midiVelocity 46>1*1/128 s1*227/960 <acousticsnare-\midiVelocity 81 tambourine-\midiVelocity 46>1*1/128
  s1*47/192 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 tambourine-\midiVelocity 46>1*1/128
  s1*77/320 <acousticsnare-\midiVelocity 81 tambourine-\midiVelocity 46>1*1/128 s1*49/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 tambourine-\midiVelocity 46>1*1/128 s1*47/192 <acousticsnare-\midiVelocity 81 tambourine-\midiVelocity 46>1*1/128
  s1*47/192 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 tambourine-\midiVelocity 46>1*1/128
  s1*239/960 <acousticsnare-\midiVelocity 81 tambourine-\midiVelocity 46>1*1/128 s1*77/320 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*151/640 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*53/960 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*107/1920 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*53/960 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128
  s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*77/320 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*461/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*47/192 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*47/192 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*227/1920 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*107/1920 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*53/960 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*227/1920 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*53/960 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*107/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*89/384 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*47/192 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*47/192 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*47/192 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*227/1920 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81 s1*19/160 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*77/320 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*47/192 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*461/1920 acousticsnare1*1/128-\midiVelocity 81
  s1*77/320 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128
  s1*73/640 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81
  s1*73/640 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128
  s1*469/1920 acousticsnare1*1/128-\midiVelocity 81 s1*47/192 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128
  s1*77/320 acousticsnare1*1/128-\midiVelocity 81 s1*77/320 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128 s1*461/1920 acousticsnare1*1/128-\midiVelocity 81
  s1*223/960 acousticsnare1*1/128-\midiVelocity 81
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*17/1920 acousticsnare1*1/128-\midiVelocity 75 s1*3/320 acousticsnare1*1/128-\midiVelocity 75
  s1*17/1920 acousticsnare1*1/128-\midiVelocity 75 s1*17/1920 acousticsnare1*1/128-\midiVelocity 75 s1*3/320 acousticsnare1*1/128-\midiVelocity 75
  s1*17/1920 acousticsnare1*1/128-\midiVelocity 75 s1*17/1920 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 splashcymbal-\midiVelocity 71 crashcymbalb-\midiVelocity 80>1*1/128 s1*713/1920 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81 splashcymbal-\midiVelocity 71>1*1/128
  s1*473/960 <acousticbassdrum-\midiVelocity 89 acousticsnare-\midiVelocity 81>1*1/128 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*47/192 acousticsnare1*1/128-\midiVelocity 75 s1*227/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 81
  s1*73/640 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*3/320 acousticsnare1*1/128-\midiVelocity 75 s1*17/1920 acousticsnare1*1/128-\midiVelocity 75
  s1*17/1920 electricsnare1*1/128-\midiVelocity 78 s1*17/1920 acousticsnare1*1/128-\midiVelocity 75 s1*3/320 electricsnare1*1/128-\midiVelocity 78
  s1*17/1920 acousticsnare1*1/128-\midiVelocity 75 s1*13/960 <bassdrum-\midiVelocity 91 electricsnare-\midiVelocity 84>1*1/128 s1*89/240 electricsnare1*1/128-\midiVelocity 78
  s1*53/960 electricsnare1*1/128-\midiVelocity 78 s1*53/960 <bassdrum-\midiVelocity 91 electricsnare-\midiVelocity 84>1*1/128
  s1*321/640 <bassdrum-\midiVelocity 91 electricsnare-\midiVelocity 84>1*1/128 s1*73/640 electricsnare1*1/128-\midiVelocity 78 s1*53/960 electricsnare1*1/128-\midiVelocity 78
  s1*107/1920 <bassdrum-\midiVelocity 91 electricsnare-\midiVelocity 84 crashcymbalb-\midiVelocity 80>1*1/128
  s1*679/1920 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 <acousticsnare-\midiVelocity 81 splashcymbal-\midiVelocity 71 crashcymbalb-\midiVelocity 80>1*1/128
  s1*47/192 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 splashcymbal-\midiVelocity 71 crashcymbalb-\midiVelocity 80>1*1/128 s1*89/240 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*947/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*49/960 acousticsnare1*1/128-\midiVelocity 75
  s1*47/192 acousticsnare1*1/128-\midiVelocity 75 s1*73/640 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*461/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*239/960 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128 s1*227/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*47/384 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*107/1920 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*53/960 <acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*227/1920 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*53/960 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*107/1920 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*227/1920 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*47/192 <acousticsnare-\midiVelocity 75 electricsnare-\midiVelocity 78>1*1/128 s1*73/640 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81 electricsnare-\midiVelocity 84>1*1/128
  s1*457/960 <marchsticks-\midiVelocity 56 bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*49/960 acousticsnare1*1/128-\midiVelocity 81 s1*47/192 <marchsticks-\midiVelocity 56 bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128
  s1*227/1920 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75 s1*107/1920 acousticsnare1*1/128-\midiVelocity 81
  s1*469/1920 <marchsticks-\midiVelocity 56 bassdrum-\midiVelocity 91>1*1/128 s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 <bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*19/160 acousticsnare1*1/128-\midiVelocity 75 s1*53/960 acousticsnare1*1/128-\midiVelocity 75
  s1*53/960 <marchsticks-\midiVelocity 56 bassdrum-\midiVelocity 91 acousticsnare-\midiVelocity 81>1*1/128 s1*69/640
}

\score {
  \new StaffGroup <<
    \new Staff \with { instrumentName = "Trumpets" shortInstrumentName = "Tpt." } {
      \scoreMeter \scoreKey \clef treble
      \tempo 4 = 101
      <<
        \new Voice { \voiceOne \trumpetsOne }
        \new Voice { \voiceTwo \trumpetsTwo }
      >>
      \bar "|."
    }
    \new Staff \with { instrumentName = "French horns" shortInstrumentName = "Hn." } {
      \scoreMeter \scoreKey \clef treble
      <<
        \new Voice { \voiceOne \hornsOne }
        \new Voice { \voiceTwo \hornsTwo }
        \new Voice { \voiceThree \hornsThree }
      >>
    }
    \new Staff \with { instrumentName = "Trombones" shortInstrumentName = "Tbn." } {
      \scoreMeter \scoreKey \clef bass
      <<
        \new Voice { \voiceOne \trombonesOne }
        \new Voice { \voiceTwo \trombonesTwo }
      >>
    }
    \new Staff \with { instrumentName = "Tubas" shortInstrumentName = "Tba." } {
      \scoreMeter \scoreKey \clef bass
      \tubas
    }
    \new Staff \with { instrumentName = "Clarinets" shortInstrumentName = "Cl." } {
      \scoreMeter \scoreKey \clef treble
      <<
        \new Voice { \voiceOne \clarinetsOne }
        \new Voice { \voiceTwo \clarinetsTwo }
      >>
    }
    \new Staff \with { instrumentName = "Oboes" shortInstrumentName = "Ob." } {
      \scoreMeter \scoreKey \clef treble
      \oboes
    }
    \new Staff \with { instrumentName = "Piccolos" shortInstrumentName = "Picc." } {
      \scoreMeter \scoreKey \clef treble
      \piccolos
    }
    \new DrumStaff \with { instrumentName = "Percussion" shortInstrumentName = "Perc." drumStyleTable = #ceremonialPercussionStyle } {
      \scoreMeter
      <<
        \new DrumVoice { \voiceOne \percussionOne }
        \new DrumVoice { \voiceTwo \percussionTwo }
      >>
    }
  >>
  \layout {
    indent = 28\mm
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
    \new Staff \with {
      instrumentName = "Trumpets"
      midiInstrument = "trumpet"
    } {
      \set Staff.midiExpression = #(/ 91 100)
      \set Staff.midiPanPosition = #(/ -16 64)
      \set Staff.midiReverbLevel = #(/ 28 127)
      \set Staff.midiChorusLevel = #0
      <<
        \new Voice { \trumpetsPlaybackOne }
        \new Voice { \trumpetsPlaybackTwo }
      >>
    }
    \new Staff \with {
      instrumentName = "French horns"
      midiInstrument = "french horn"
    } {
      \set Staff.midiExpression = #(/ 83 100)
      \set Staff.midiPanPosition = #(/ 7 64)
      \set Staff.midiReverbLevel = #(/ 28 127)
      \set Staff.midiChorusLevel = #0
      <<
        \new Voice { \hornsPlaybackOne }
        \new Voice { \hornsPlaybackTwo }
        \new Voice { \hornsPlaybackThree }
      >>
    }
    \new Staff \with {
      instrumentName = "Trombones"
      midiInstrument = "trombone"
    } {
      \set Staff.midiExpression = #(/ 87 100)
      \set Staff.midiPanPosition = #(/ 17 64)
      \set Staff.midiReverbLevel = #(/ 28 127)
      \set Staff.midiChorusLevel = #0
      <<
        \new Voice { \trombonesPlaybackOne }
        \new Voice { \trombonesPlaybackTwo }
        \new Voice { \trombonesPlaybackThree }
      >>
    }
    \new Staff \with {
      instrumentName = "Tubas"
      midiInstrument = "tuba"
    } {
      \set Staff.midiExpression = #(/ 96 100)
      \set Staff.midiReverbLevel = #(/ 28 127)
      \set Staff.midiChorusLevel = #0
      \tubasPlayback
    }
    \new Staff \with {
      instrumentName = "Clarinets"
      midiInstrument = "clarinet"
    } {
      \set Staff.midiExpression = #(/ 80 100)
      \set Staff.midiPanPosition = #(/ -10 64)
      \set Staff.midiReverbLevel = #(/ 28 127)
      \set Staff.midiChorusLevel = #0
      <<
        \new Voice { \clarinetsPlaybackOne }
        \new Voice { \clarinetsPlaybackTwo }
      >>
    }
    \new Staff \with {
      instrumentName = "Oboes"
      midiInstrument = "oboe"
    } {
      \set Staff.midiExpression = #(/ 77 100)
      \set Staff.midiPanPosition = #(/ -4 64)
      \set Staff.midiReverbLevel = #(/ 28 127)
      \set Staff.midiChorusLevel = #0
      \oboesPlayback
    }
    \new Staff \with {
      instrumentName = "Piccolos"
      midiInstrument = "piccolo"
    } {
      \set Staff.midiExpression = #(/ 74 100)
      \set Staff.midiPanPosition = #(/ 6 64)
      \set Staff.midiReverbLevel = #(/ 28 127)
      \set Staff.midiChorusLevel = #0
      \piccolosPlayback
    }
    \new DrumStaff \with {
      instrumentName = "Percussion"
      midiInstrument = "orchestra kit"
      drumPitchTable = #(alist->hash-table midiDrumPitches)
    } {
      \set DrumStaff.midiExpression = #(/ 91 100)
      \set DrumStaff.midiReverbLevel = #(/ 28 127)
      \set DrumStaff.midiChorusLevel = #0
      \percussionPlayback
    }
  >>
  \midi {
    \tempo 4 = 101
    \context {
      \Score
      midiChannelMapping = #'staff
      midiMinimumVolume = #(/ 100.25 127)
      midiMaximumVolume = #(/ 100.25 127)
    }
  }
}
