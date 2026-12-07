\version "2.24.4"

% Transcription of Teresa Teng’s recording with MuScriptor Large.

\header {
  title = \markup \override #'(font-name . "Source Han Serif") "虹彩妹妹"
  subtitle = \markup \override #'(font-name . "Source Han Serif") "鄧麗君"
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
scoreKey = { \key b \minor }

#(define transcriptionPercussionStyle
   (alist->hash-table
    '((acousticbassdrum () #f -3)
      (bassdrum () #f -3)
      (acousticsnare () #f 1)
      (lowfloortom () #f -3)
      (closedhihat cross #f 5)
      (highfloortom () #f -2)
      (lowtom () #f -1)
      (openhihat xcircle #f 5)
      (himidtom () #f 2)
      (crashcymbala xcircle #f 6)
      (ridecymbala cross #f 6)
      (tambourine triangle #f 4))))

% Notated parts.
partOne = \fixed c' {
  % Measure 1
  R1*4 |
  b8 b8 a8 fis8 b4 a8 fis8 |
  b8 b8~ b8 a8 b2 |
  b4 b16 a16 fis8 b4 fis8 fis8 |
  e8 e8~ e8 d8 e4 r4 |
  % Measure 9
  fis4 fis8 a8 b4 b8 a8 |
  fis8 fis8~ fis8 a8 d2 |
  fis4 fis8. cis'16 fis2 |
  b,4 b,8 a,8 b,8 b,8 r4 |
  b4 a8 fis8 b4 gis8 fis8 |
  b4. a8 b8 e'8 d'8 e'8 |
  b4 b16 a16 fis8 b8 a'8 fis'8 fis'8 |
  e'8 e'8 e'8 cis'8 e'2 |
  % Measure 17
  fis4 fis8 a'8 b4 cis'8 a8 |
  fis2 d2 |
  fis8 fis8 fis8 fis8 fis8 fis8 fis8 d'8 |
  d'32 b8.~ b32~ b2~ b32 r8. r32 |
  R1*8 |
  b8 b8 a8 fis8 b4 a8 fis8 |
  b8 b,8~ b,8 a8 b4 r4 |
  b4 b16 a16 fis16 r16 b4 fis8 fis8 |
  e8 e8 r8 d8 e8 r8 r4 |
  % Measure 33
  fis4 fis8 a8 b8 r16. b32~ b8 a8 |
  fis8 fis8 r8 a8 d8 r8 r4 |
  fis4 fis8. cis'16 fis8 r8 r4 |
  b,8 r8 b,8 a,8 b,8 b,8 r4 |
  b4 a8 fis16 r16 b,4 gis8 fis8 |
  b,4 r16. a8 b32~ b8 e'8 d8 e'8 |
  b,4 b,16 a16 fis16 r16 b,8 a8 fis8 fis8 |
  e8 e8 e8 cis8 e8 r8 r4 |
  % Measure 41
  fis4 fis8 a8 b8 r8 cis'8 a8 |
  fis4 r4 d8 r8 r4 |
  fis8 fis8 fis8 fis8 fis8 fis8 fis8 d8 |
  b,8 r8 r2. |
  R1*8 |
  b8 b8 a8 fis8 b,8 r8 a8 fis8 |
  b8 b8 r8 a8 b8 r8 r4 |
  b8 r8 b16 a16 fis8 b4 fis8 fis8 |
  e8 e8~ e8 d8 e8 r8 r4 |
  % Measure 57
  fis4 fis8 a8 b4 b8 a8 |
  fis8 fis8 r8 a16 r16 d8 r8 r4 |
  fis4 fis8 r16 cis16 fis8 r8 r4 |
  b,8 r8 b,8 a,8 b,8 b,8 r4 |
  b4 a8 fis8 b4 gis8 fis8 |
  b8. r16 r8 r32 a16.~ a32 b8 e'16. d'8 e'8~ |
  e'32 b8.~ b32~ b32 b32 a16. fis16 r32 r32 b16. a'8 fis8 r32 fis16.~ |
  fis32 r32 e16 e8 r16 e16 cis8 r32 e16. r8 r4 |
  % Measure 65
  fis4 fis8 a'8 b4 cis'8 a8 |
  fis4 r4 d8 d8~ d4~ |
  d32 fis16. fis8 r16 fis8 fis16~ fis16 fis8~ fis32 fis32~ fis8 d'8 |
  d32 b,16. b,8~ b,16 b,8.~ b,8~ b,32 b,16.~ b,8. r16 |
  r4 fis4. fis8~ fis16. fis8~ fis32~ |
  fis32 fis8. fis32~ fis4~ fis16. fis8~ fis32~ fis32 b8.~ b32 |
  b4.~ b16 a16~ a8~ a32 b16.~ b4~ |
  b2. r4 |
  % Measure 73
  R1 |
}

partTwoOne = \fixed c' {
  % Measure 1
  <b, b>8 r16 b32 b32 b16 r16 d'8 b8 a8 fis8 e8 |
  <fis, ais, cis fis>8 r16 fis32 fis32 fis16 r16 a8 fis8 e8 d8 cis8 |
  b,,2 b,,2 |
  b,,2 b,,4. <b,, fis, b, d fis>8 |
  b,,4 <b,, fis, b, d fis>8. <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 b,,8 b,,8 |
  <b,, fis, b, d fis>4 <b,, fis, b, d fis>8. <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 b,,8 b,,8 |
  b,,4 <b, d fis b>8 r16 <b, d fis b>16 <b, d fis b>8 <b, d fis b>8 <b, d fis b>8 <b, d fis b>8 |
  <a,, e, a, cis e a>4 <a,, e, a, cis e a>8 r16 <a,, e, a, cis e a>16 <a,, e, a, cis e a>8 <a,, e, a, cis e a>8 <a,, e, a, cis e a>8 <g,, d, g, b, d g>8 |
  % Measure 9
  <d, a, d fis>4 <d, a, d fis>8 <d, a, d fis>16 <d, a, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 r4 |
  <d, a, d fis>4 <d, a, d fis>8 <d, a, d fis>16 <d, a, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  <d, a, d fis>4 <d, a, d fis>8. <fis, ais, cis fis>16 <fis, ais, cis fis>8 <fis, ais, cis fis>8 <fis, ais, cis e fis>8 <fis, ais, cis d fis>8 |
  <b,, fis, b, d fis>4 <b,, fis, b, d fis>8. <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis fis'>8 <b,, fis, b, d fis e'>8 <b,, fis, b, d fis d'>8 |
  <b,, fis, b, d fis b>4 <b,, fis, b, d fis>8. <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, cis d fis>8 <b,, fis, b, cis d fis>8 |
  <b,, fis, b, d fis>4 <b,, fis, b, d fis>8. <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d e fis>8 |
  <b,, fis, b, d fis>4 <b,, fis, b, d fis>8. <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  <a,, e, a, cis e>4 <a,, e, a, cis e>8. <a,, e, a, cis e>16 <a,, e, a, cis e>8 <a,, e, a, cis e>8 <a,, e, a, cis e>8 <a,, e, a, cis e>8 |
  % Measure 17
  <d, a, d fis>4 <d, a, d fis>8. <d, a, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 |
  <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 |
  <b,, fis, b, d fis>32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8 <b,, fis, b, d fis>16 <b,, fis, b, d fis>32~ <b,, fis, b, d fis>16. <b,, fis, b, d fis>16 <b,, fis, b, d fis>16.~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8 r16. |
  r32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32 r8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>4 |
  <b,, fis, b, d fis>4~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8 <b,, fis, b, d fis>16 <b,, fis, b, d fis>32~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>16. <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>16 <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>16.~ |
  <b,, fis, b, d fis>32 <a,, e, a, cis e>8 <a,, e, a, cis e>16 <a,, e, a, cis e>32~ <a,, e, a, cis e>32 <a,, e, a, cis e>16. <a,, e, a, cis e>8 r8 <a,, e, a, cis e>8 <a,, e, a, cis e>8 r8 |
  % Measure 25
  <d, a, d fis>8 r8 <d, a, d fis>8 a8~ a32 b16. <b,, fis, b, d fis d'>8 <b,, fis, b, d fis b>8~ <b,, fis, b, d fis b>32 a16.~ |
  a32 <d, a, d fis>8 r16. r32 <d, a, d fis>8 a16.~ a8 d8 d8 b,8 |
  f8 f8 d,8 f8~ f8 fis8 fis4 |
  b,4 b,8 b,8 b,8 b,8 b,4 |
  <b,, fis, b, d fis b>4 <b,, fis, b, d fis b>8. <b,, fis, b, d fis b>16 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>8 |
  <b,, fis, b, d fis b>4 <b,, fis, b, d fis b>8. <b,, fis, b, d fis b>16 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>8 |
  <b,, fis, b, d fis b>4 <b,, fis, b, d fis b>8. <b,, fis, b, d fis b>16 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>8 |
  <a,, e, a, cis e a>4 <a,, e, a, cis e a>8. <a,, e, a, cis e a>16 <a,, e, a, cis e a>8 <a,, e, a, cis e a>8 <a,, e, a, cis e a>8 <a,, e, a, cis e a>8 |
  % Measure 33
  <d, a, d fis>4~ <d, a, d fis>32 <d, a, d fis>16. <d, a, d fis>16 <d, a, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  <d, a, d fis>4 <d, a, d fis>8 <d, a, d fis>16 <d, a, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  <d, a, d fis>4 <d, a, d fis>8 <d, a, d fis>16. <d, a, d fis>32~ <d, a, d fis>32 <d, a, d fis>8 <fis, ais, cis fis>16.~ <fis, ais, cis fis>32 <fis, ais, cis fis>8 <fis, ais, cis fis>16.~ |
  <fis, ais, cis fis>32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8 <b,, fis, b, d fis>16 <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  <b,, fis, b, d fis>4 <b,, fis, b, d fis>8 <b,, fis, b, d fis>16 <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8~ <b,, fis, b, d fis>8~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>16.~ |
  <b,, fis, b, d fis>32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8. <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  <b,, fis, b, d fis>4 <b,, fis, b, d fis>8. <b,, fis, b, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>4 |
  <a,, e, a, cis e>4~ <a,, e, a, cis e>32 <a,, e, a, cis e>8~ <a,, e, a, cis e>32 <a,, e, a, cis e>16 <a,, e, a, cis e>8 <a,, e, a, cis e>8 <a,, e, a, cis e>8 <a,, e, a, cis e>8 |
  % Measure 41
  <d, a, d fis>4 <d, a, d fis>8. <d, a, d fis>16 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 |
  <d, a, d fis>4 <d, a, d fis>8. <d, a, d fis>16 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <g,, d, g, b, d g>8 |
  <d, a, d fis>4 <d, a, d fis>8. <d, a, d fis>16 <d, a, d fis>8 <fis,, cis, fis, ais, cis fis>8 <fis,, cis, fis, ais, cis fis>8 <fis,, cis, fis, ais, cis fis>8 |
  <b,, fis, b, d fis>4~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8 <b,, fis, b, d fis>16 <b,, fis, b, d fis>32~ <b,, fis, b, d fis>32 r8 <b,, fis, b, d fis>16.~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8 <b,, fis, b, d fis>16.~ |
  <b,, fis, b, d fis>32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32~ <b,, fis, b, d fis>32 r8 <b,, fis, b, d fis>16.~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8 r16. |
  r32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32~ <b,, fis, b, d fis>32 r16. <b,, fis, b, d fis>8 <b,, fis, b, d fis>4 |
  <b,, fis, b, d fis>4 <b,, fis, b, d fis>4 r8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>4 |
  <a,, e, a, cis e>4~ <a,, e, a, cis e>32 <a,, e, a, cis e>8.~ <a,, e, a, cis e>32~ <a,, e, a, cis e>32 r16. <a,, e, a, cis e>8 <a,, e, a, cis e>8 <a,, e, a, cis e>16 <a,, e, a, cis e>16 |
  % Measure 49
  <d, a, d fis>8 <d, a, d fis>16 <d, a, d fis>16 <d, a, d fis>8 <d, a, d fis>16 <d, a, d fis>16 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>16 <d, a, d fis>16 |
  <d, a, d fis>8 <d, a, d fis>16 <d, a, d fis>16 <d, a, d fis>8~ <d, a, d fis>32 <d, a, d fis>16 <d, a, d fis>32~ <d, a, d fis>32 <d, a, d fis>8 <d, a, d fis>16. <d, a, d fis>8 <d, a, d fis>8~ |
  <d, a, d fis>32 <d, a, d fis>8.~ <d, a, d fis>32 <d, a, d fis>8~ <d, a, d fis>32 fis16.~ fis8~ fis32 <fis, cis fis>16.~ <fis, cis fis>32 <fis, cis fis>8 <d, fis>16.~ |
  <d, fis>32 <b,, fis, b,>8.~ <b,, fis, b,>32 <b,, fis, b,>8 a,16 <fis, b,>16~ <fis, b,>8 b,8~ b,4 |
  r4 <d, a, d fis>8 r16 <fis, b, d fis>16 <fis, b, d fis>8 <fis, b, d fis>8~ <fis, b, d fis>8 <fis, b, d fis>8 |
  b,,4 <fis, b, d fis>8 r16 <fis, b, d fis>16 <fis, b, d fis>8 <fis, b, d fis>8~ <fis, b, d fis>8 <fis, b, d fis>8 |
  b,,4 <fis, b, d fis>8 r16 <fis, b, d fis>16 <fis, b, d fis>8 <fis, b, d fis>8 <fis, b, d fis>8 <fis, b, d fis>8 |
  <a,, e, a, cis e>4 <a,, e, a, cis e>8 d8 <a,, e, a, cis e>8 <a,, e, a, cis e>8 <a,, e, a, cis e>8 <a,, e, a, cis e>8 |
  % Measure 57
  <d, a, d fis>4 <d, a, d fis>8 <d, a, d fis>16 <d, a, d fis>16 b4 b4 |
  <d, a, d fis>4 <d, a, d fis>8 a8 <d, a, d fis b>8 <d, a, d fis>8 <d, a, b, d fis>8 <d, g, a, d fis>8 |
  <d, a, d fis>4 <d, a, d fis>8 <d, a, d fis>16 <d, a, d fis cis' e'>16 <d, a, d fis cis' e'>8 <d, a, cis d fis>8 <d, a, cis d fis>8 <d, g, a, d fis>8 |
  <b,, fis, b, d fis>4 <b,, fis, b, d fis>4 <b,, fis, b, d fis>8 <b,, fis, b, d fis fis'>8 <b,, fis, b, d fis e'>8 <b,, fis, b, d fis d'>8 |
  b2 <b,, fis, b, d fis b>8 <b,, fis, b, d fis d'>8 cis'4 |
  <b,, fis, b, d fis b>4~ <b,, fis, b, d fis b>32 <b,, fis, b, d fis b>8.~ <b,, fis, b, d fis b>32 <b,, fis, b, d fis b>16 <b,, fis, b, d fis b>16. <b,, fis, b, d fis b>16.~ <b,, fis, b, d fis b>32 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>16.~ |
  <b,, fis, b, d fis b>32 <b,, fis, b, d fis b>8.~ <b,, fis, b, d fis b>32~ <b,, fis, b, d fis b>32 <b,, fis, b, d fis b>8.~ <b,, fis, b, d fis b>32 <b,, fis, b, d fis b>16 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>16~ <b,, fis, b, d fis b>32 <b,, fis, b, d fis b>8 <b,, fis, b, d fis b>16.~ |
  <b,, fis, b, d fis b>32 <a,, e, a, cis e a>8.~ <a,, e, a, cis e a>32~ <a,, e, a, cis e a>32 <a,, e, a, cis e a>8.~ <a,, e, a, cis e a>32~ <a,, e, a, cis e a>32 <a,, e, a, cis e a>8 <a,, e, a, cis e a fis'>16.~ <a,, e, a, cis e a fis'>32 <a,, e, a, cis e a e'>8 <a,, e, a, cis e a d'>16.~ |
  % Measure 65
  <a,, e, a, cis e a d'>32 <d, a, d fis>8.~ <d, a, d fis>32 <d, a, d fis>8 <d, a, d fis>8 b2 |
  fis'1~ |
  fis'32 <d, a, d fis>8.~ <d, a, d fis>32~ <d, a, d fis>16 <d, a, d fis>8. <d, a, d fis>16 <d, a, d fis>8~ <d, a, d fis>32 <d, fis, ais, cis d fis>32~ <d, fis, ais, cis d fis>8 <d, fis, ais, cis d fis>8 |
  <d, fis, ais, cis d fis>8 <b,, fis, b, d fis b>8~ <b,, fis, b, d fis b>8 b8~ b8~ b32 <b,, fis, b, d fis>16.~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>8~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>16~ |
  <b,, fis, b, d fis>16 <b,, fis, b, d fis>8. <d, a, d fis>4. <d, a, d fis>8~ <d, a, d fis>16. <d, a, d fis>8~ <d, a, d fis>32~ |
  <d, a, d fis>32 <fis,, cis, fis, ais, cis fis>8. <fis,, cis, fis, ais, cis fis>32~ <fis,, cis, fis, ais, cis fis>4~ <fis,, cis, fis, ais, cis fis>16. <fis,, cis, fis, ais, cis fis>8~ <fis,, cis, fis, ais, cis fis>32~ <fis,, cis, fis, ais, cis fis>32 <b,, fis, b, d fis>8.~ <b,, fis, b, d fis>32~ |
  <b,, fis, b, d fis>4.~ <b,, fis, b, d fis>16 <a,, e, a, cis e>16~ <a,, e, a, cis e>8~ <a,, e, a, cis e>32 <b,, fis, b, d fis>16.~ <b,, fis, b, d fis>4~ |
  <b,, fis, b, d fis>2. <b,, fis, b, d fis>4~ |
  % Measure 73
  <b,, fis, b, d fis>4~ <b,, fis, b, d fis>16 r8. r2 |
}

partTwoTwo = \fixed c' {
  % Measure 1
  s1*2 |
  s4 <b, d fis>8. <b, d fis>16 <b, d fis>8 <b, d fis>8~ <b, d fis>8 s8 |
  s4 <b, d fis>8. <b, d fis>16 <b, d fis>8 <b, d fis>8~ <b, d fis>8 s8 |
  s1*47 |
  s2 s8 fis,8 d,4 |
  s1*3 |
  s4. <a,, e, a, cis e>16 <a,, e, a, cis e>16 s2 |
  % Measure 57
  s2 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 <d, a, d fis>8 |
  s4. <d, a, d fis>16 <d, a, d fis>16 s2 |
  s1*2 |
  <b,, fis, b, d fis>4 <b,, fis, b, d fis>4 s4 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  s1*3 |
  % Measure 65
  s2 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 |
  <d, a, d fis>4 <d, a, d fis>8 <d, a, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8 <b,, fis, b, d fis>8~ <b,, fis, b, d fis>32 <b,, fis, b, d fis>16.~ |
  <b,, fis, b, d fis>32 s8. s32 s2. |
  s4. <b,, fis, b, d fis>8~ <b,, fis, b, d fis>16 <b,, fis, b, d fis>16. s16. s4 |
  s1*5 |
}

partThree = \fixed c' {
  % Measure 1
  b,,,8 r8 r2. |
  fis,,8 r8 r2. |
  b,,,4.~ b,,,16 fis,,16 b,,8 fis,,8 b,,8 fis,,8 |
  b,,4 b,,,8. fis,,16 b,,8 fis,,8~ fis,,8 b,,,8 |
  b,,,4 r8. fis,,16 b,,8 fis,,8 b,,8 fis,,8 |
  b,,,4 r8. fis,,16 b,,8 fis,,8 b,,,8 fis,,8 |
  b,,,4 r8. fis,,16 b,,8 a,,8 fis,,8 e,,8 |
  a,,4 r8. e,,16 a,,8 g,,8 fis,,8 e,,8 |
  % Measure 9
  d,,4 r8. a,,16 b,,8 a,,8 fis,,8 e,,8 |
  d,,4 r8. a,,16 b,,8 a,,8 fis,,8 e,,8 |
  d,,4 r8. a,,16 fis,,8 e,,8 d,,8 cis,,8 |
  b,,,4 r8. fis,,16 fis,,8 a,,8 b,,8 a,,8 |
  b,,4 d,,8. fis,,16 b,,8 fis,,8 b,,,8 fis,,8 |
  b,,,4 r8. fis,,16 b,,8 fis,,8 b,,8 fis,,8 |
  b,,,4 r8. fis,,16 b,,8 a,,8 fis,,8 e,,8 |
  a,,,4 r8 e,,8 a,,8 fis,,8 fis,,8 e,,8 |
  % Measure 17
  d,,4 d,,4 b,,8 a,,8 fis,,8 e,,8 |
  d,,4 r8. a,,16 b,,8 a,,8 fis,,8 e,,8 |
  d,,4 r8. d,,16 fis,,8 e,,8 d,,8 cis,,8 |
  b,,,32 b,,,8.~ b,,,32~ b,,,32 b,,,8 fis,,16.~ fis,,8~ fis,,32 d,16.~ d,8~ d,32 r16. |
  r32 b,,,8.~ b,,,32~ b,,,32 b,,,8.~ b,,,32 r8 b,,,8 b,,,4 |
  b,,,4~ b,,,32 b,,,8.~ b,,,32~ b,,,32 r16. b,,,8 b,,,4 |
  b,,,4 b,,,4 r8 b,,,8 b,,,4~ |
  b,,,32 a,,,8.~ a,,,32~ a,,,32 a,,,8.~ a,,,32 r8 a,,,8 a,,,8 r8 |
  % Measure 25
  d,,8 r8 d,,8 r8 r8 b,,,8 b,,,8~ b,,,32 r16. |
  r32 d,,8 r16. r32 d,,8 r16. r8 b,,,8 b,,,8 r8 |
  d,,8 r8 d,,8 r8 r8 fis,,8 fis,,8 r8 |
  dis,,8 r8 dis,,8 r8 r8 fis,,8 fis,,8 dis,,8 |
  b,,,4 b,,,8. fis,,16 b,,8 fis,,8 b,,8 fis,,8 |
  b,,,4 b,,,8. fis,,16 b,,8 fis,,8 b,,8 fis,,8 |
  b,,,4 r8. fis,,16 b,,8 a,,8 fis,,8 e,,8 |
  a,,4 r8. e,,16 a,,8 g,,8 fis,,8 e,,8 |
  % Measure 33
  d,,4~ d,,32 d,,8~ d,,32 a,,16 b,,8 a,,8 fis,,8 e,,8 |
  d,,4 d,,8. a,,16 b,,8 a,,8 fis,,8 e,,8 |
  d,,4.~ d,,16. a,,32~ a,,32 fis,,8 e,,16.~ e,,32 d,,8 cis,,16.~ |
  cis,,32 b,,,8.~ b,,,32 r8. fis,,16 fis,,8 e,,8 b,,,4 |
  b,,,4 r8. fis,,16 b,,8 fis,,8 b,,8~ b,,32 fis,,16.~ |
  fis,,32 b,,8.~ b,,32~ b,,8 r16 fis,,16 b,,8 fis,,8 b,,8 fis,,8 |
  b,,4. r16 fis,,16 b,,8 a,,8 fis,,4 |
  a,,4. a,,16 e,,16 a,,8 g,,8 fis,,8 e,,8 |
  % Measure 41
  d,,4 d,,8. a,,16 b,,8 a,,8 fis,,8 e,,8 |
  d,,2 b,,8 a,,8 fis,,8 e,,8 |
  d,,4 d,,8. b,,16 fis,,8 e,,8 d,,8 cis,,8 |
  b,,,4.~ b,,,32 r16 fis,,,32~ fis,,,32 a,,,8 b,,,16.~ b,,,32 a,,,8 b,,,16.~ |
  b,,,32 b,,,8.~ b,,,32~ b,,,32 b,,,8.~ b,,,32~ b,,,32 r8 b,,,16.~ b,,,32 b,,,8 r16. |
  r32 b,,,8.~ b,,,32~ b,,,32 b,,,8.~ b,,,32~ b,,,32 r16. b,,,8 b,,,4 |
  b,,,4 b,,,4 r8 b,,,8 b,,,4 |
  a,,,4~ a,,,32 a,,,8.~ a,,,32~ a,,,32 r16. a,,,8 e,4 |
  % Measure 49
  d,,4 d,,4 r8 b,,,8 b,,,4 |
  d,,4 d,,4~ d,,32 r8 b,,,16. b,,,4~ |
  b,,,32 d,,8.~ d,,32 d,,8~ d,,32 r16. r8 r32 fis,,16.~ fis,,32 fis,,8 r16. |
  r32 b,,8.~ b,,32 b,,8 r16 fis,16~ fis,8 fis,,8 d,,4 |
  r4 d,,8 r16 fis,,16 b,,8 fis,,8 b,,,8 fis,,8 |
  b,,,4 r8. fis,,16 b,,8 fis,,8 b,,,8 fis,,8 |
  b,,,4 d,,8 r16 fis,,16 b,,8 a,,16 b,,16 fis,,8 e,,8 |
  a,,,4.~ a,,,16 e,,16 a,,8 g,,8 fis,,8 e,,8 |
  % Measure 57
  d,,4.~ d,,16 a,,16 b,,8. b,,16 b,,8 e,,8 |
  d,,4 r8. a,,16 b,,8 a,,8 fis,,8 e,,8 |
  d,,4 r8. d,,16 fis,,8 e,,8 d,,8 cis,,8 |
  b,,,2 fis,,8 a,,8 b,,8 a,,8 |
  b,,4 d,,8. fis,,16 b,,8 fis,,8 b,,,8 fis,,8 |
  b,,2 fis,,16 b,,16. fis,,16.~ fis,,32 b,,8 fis,,16.~ |
  fis,,32 b,,,8.~ b,,,32~ b,,,4 fis,,16 b,,8 a,,16~ a,,32 fis,,8 e,,16.~ |
  e,,32 a,,,8.~ a,,,32~ a,,,8.~ a,,,32 e,,32~ e,,32 a,,8 g,,16.~ g,,32 fis,,8 e,,16.~ |
  % Measure 65
  e,,32 d,,8.~ d,,32~ d,,8. a,,16 b,,8 a,,8 fis,,8 e,,8 |
  d,,4.~ d,,16 a,,16 b,,8 a,,8 fis,,8~ fis,,32 e,,16.~ |
  e,,32 d,,8.~ d,,32~ d,,16 r8. b,,16 fis,,8~ fis,,32 e,,32~ e,,8 d,,8 |
  cis,,8 b,,,8~ b,,,8 r8 r16 d,,16. fis,,16.~ fis,,32 a,,8~ a,,32 fis,,16~ |
  fis,,16 a,,8. d,,4. d,,8~ d,,16. d,,8~ d,,32~ |
  d,,32 fis,,8. fis,,32~ fis,,4~ fis,,16. fis,,8~ fis,,32~ fis,,32 b,,8.~ b,,32 |
  b,,4.~ b,,16 a,,16~ a,,8~ a,,32 b,,16.~ b,,4~ |
  b,,2. b,,4~ |
  % Measure 73
  b,,4~ b,,16 r8. r2 |
}

partFourOne = \drummode {
  % Measure 1
  <acousticsnare highfloortom>16 r8. r2. |
  <acousticsnare highfloortom>16 r8. r2. |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 r8 <bassdrum closedhihat>16 r16 |
  closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 |
  % Measure 9
  <bassdrum closedhihat>16 r8. tambourine16 r16 tambourine16 r16 r4 tambourine16 r16 tambourine16 r16 |
  tambourine16 r8. tambourine16 r16 tambourine16 r16 r4 tambourine16 r16 tambourine16 r16 |
  tambourine16 r8. <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <acousticsnare himidtom>16 himidtom16 himidtom16 himidtom16 |
  <bassdrum closedhihat>16 r8. <bassdrum closedhihat>16 r16 openhihat16 r16 openhihat16 r16 <acousticsnare openhihat>16 r16 openhihat16 r16 <bassdrum openhihat>16 r16 |
  <bassdrum openhihat>16 r16 openhihat16 r16 <acousticsnare openhihat>16 r16 openhihat16 r16 openhihat16 r16 <acousticsnare openhihat>16 r16 openhihat16 r16 <bassdrum openhihat>16 r16 |
  <bassdrum openhihat>16 r16 openhihat16 r16 <acousticsnare openhihat>16 r16 openhihat16 r16 openhihat16 r16 ridecymbala16 ridecymbala16 ridecymbala16 r16 ridecymbala16 r16 |
  <bassdrum ridecymbala>16 r16 ridecymbala16 r16 <acousticsnare ridecymbala>16 r16 <bassdrum ridecymbala>16 r16 <bassdrum acousticsnare ridecymbala>16 r16 <bassdrum acousticsnare ridecymbala>16 r16 <bassdrum acousticsnare ridecymbala>16 r16 <bassdrum acousticsnare ridecymbala>16 acousticsnare16 |
  % Measure 17
  <bassdrum ridecymbala>16 r16 ridecymbala16 r16 <bassdrum acousticsnare ridecymbala>16 r16 ridecymbala16 ridecymbala16 <bassdrum ridecymbala>16 r16 <acousticsnare ridecymbala>16 ridecymbala16 ridecymbala16 r16 ridecymbala16 r16 |
  <bassdrum ridecymbala>16 r16 ridecymbala16 r16 <bassdrum acousticsnare ridecymbala>16 r16 ridecymbala16 ridecymbala16 ridecymbala16 r16 <acousticsnare ridecymbala>16 r16 ridecymbala16 r16 <bassdrum acousticsnare ridecymbala>16 r16 |
  <bassdrum ridecymbala>16 r16 ridecymbala16 r16 <bassdrum acousticsnare ridecymbala>16 r16 ridecymbala16 ridecymbala16 ridecymbala16 r16 <acousticsnare ridecymbala>16 r16 ridecymbala16 r16 <bassdrum ridecymbala>16 r16 |
  ridecymbala16 r16. closedhihat16 r32 r32 <bassdrum closedhihat>16 r16 acousticsnare16 acousticsnare32~ acousticsnare32 acousticsnare16 acousticsnare16 acousticsnare16 r32 r32 acousticsnare16 r16 <bassdrum closedhihat>16 r32 |
  r32 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r32 r32 <bassdrum acousticsnare closedhihat>16 r32 closedhihat16 acousticsnare16 closedhihat16 r16 <bassdrum acousticsnare closedhihat>16 r16 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 |
  <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 r32 <bassdrum closedhihat>16 r16 closedhihat16 r32 r32 closedhihat16 r32 <acousticsnare closedhihat>16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 <bassdrum acousticsnare closedhihat>16 r16. closedhihat16 r32 |
  r32 <bassdrum closedhihat>16 r16 closedhihat16 r32 r32 <bassdrum acousticsnare closedhihat>16 r32 closedhihat16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r16 |
  % Measure 25
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r32 acousticsnare32~ acousticsnare32 closedhihat16 r32 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16. closedhihat16 r32 |
  r32 <bassdrum closedhihat>16 r16 closedhihat16 r32 r32 <bassdrum closedhihat>16 r16 closedhihat16 acousticsnare32~ acousticsnare32 acousticsnare16 r32 acousticsnare16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r16 |
  <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 closedhihat16 closedhihat16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 closedhihat16 <acousticsnare closedhihat>16 |
  <bassdrum closedhihat>16 r16 openhihat16 r16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 himidtom16 acousticsnare16 acousticsnare16 acousticsnare16 himidtom16 r16 lowfloortom16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 |
  % Measure 33
  <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 r32 <acousticsnare closedhihat>16 r32 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 r32 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r32 r32 closedhihat16 r16 closedhihat16 r32 |
  r32 <bassdrum closedhihat>16 r16 closedhihat16 r32 <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 acousticsnare16 acousticsnare16 acousticsnare16 acousticsnare16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16. <bassdrum closedhihat>16 r32 |
  r32 <bassdrum closedhihat>16 r32 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r8. |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 r32 <acousticsnare closedhihat>16 r32 <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 |
  % Measure 41
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r8. <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 r32 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r32 r32 closedhihat16 r16 <acousticsnare closedhihat>16 r32 r32 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 acousticsnare32~ |
  acousticsnare32 <bassdrum closedhihat>16 r16 closedhihat16 r32 r32 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare32~ acousticsnare32 closedhihat16 r16 <acousticsnare closedhihat>16 r32 r32 <acousticsnare closedhihat>16 r16 closedhihat16 r32 |
  r32 <bassdrum closedhihat>16 r16 closedhihat16 r32 r32 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare32~ acousticsnare32 closedhihat16 r32 <bassdrum acousticsnare closedhihat>16 r16 <closedhihat lowtom>16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <bassdrum acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16. closedhihat16 r32 r32 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r32 r32 closedhihat16 r32 <bassdrum acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 openhihat16 r16 |
  % Measure 49
  <acousticbassdrum closedhihat>16 r16 closedhihat16 r16 <acousticbassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticbassdrum closedhihat>16 r16 <acousticbassdrum closedhihat>16 r16 closedhihat16 r16 |
  <acousticbassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 <acousticbassdrum closedhihat>16 r16. closedhihat16 r32 r32 closedhihat16 r16 <acousticbassdrum closedhihat>16 r32 <acousticbassdrum closedhihat>16 r16 closedhihat16 r16 |
  r32 <acousticbassdrum acousticsnare closedhihat>16 r8 r32 <acousticsnare openhihat>16 r16. openhihat16 acousticsnare32~ acousticsnare32 <acousticsnare openhihat>16 r16 <bassdrum openhihat>16 r32 r32 <bassdrum openhihat>16 r16 openhihat16 r32 |
  r32 <bassdrum acousticsnare openhihat>16 r32 openhihat16 r16 <acousticsnare openhihat>16 r16 <bassdrum openhihat>16 acousticsnare16 <acousticsnare openhihat>16 r16 <acousticsnare openhihat>16 r16 <bassdrum himidtom>16 himidtom32 himidtom32 himidtom16 himidtom32 himidtom32~ |
  himidtom32 r16. openhihat16 r16 <bassdrum openhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 |
  % Measure 57
  <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 |
  <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 acousticsnare16 acousticsnare16 <bassdrum openhihat>16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 |
  <bassdrum closedhihat>16 r16. closedhihat16 r32 r32 <acousticsnare closedhihat>16 r16. closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r32 <acousticsnare closedhihat>16 r32 r32 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r32 |
  r32 <bassdrum acousticsnare closedhihat>16 r16 closedhihat16 r32 r32 <acousticsnare closedhihat>16 r16. closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r32 <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r32 |
  r32 <bassdrum closedhihat>16 r16 closedhihat16 r32 r32 <acousticsnare closedhihat>16 r8 r32 r32 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r32 r32 <bassdrum closedhihat>16 r16 <acousticsnare closedhihat>16 r32 |
  % Measure 65
  r32 <bassdrum closedhihat>16 r32 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r16 closedhihat16 r16. <bassdrum closedhihat>16 r32 |
  r32 <bassdrum acousticsnare closedhihat>16 r16. closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 <bassdrum closedhihat>16 r16. <acousticsnare closedhihat>32~ <acousticsnare closedhihat>32 r16. closedhihat16 r16 |
  <bassdrum closedhihat>16 r16 <bassdrum closedhihat>16 r16 closedhihat16 r16 <acousticsnare closedhihat>16 r16 closedhihat16 acousticsnare16 r32 <bassdrum closedhihat>16 r32 r32 <acousticsnare closedhihat>16 r16. <acousticsnare ridecymbala>16 |
  r16 <bassdrum ridecymbala>16 r8 <bassdrum ridecymbala>16 r8 ridecymbala16 r8 <acousticsnare ridecymbala>16 r16 r16. <acousticsnare ridecymbala>16 r16. |
  r32 <bassdrum acousticsnare ridecymbala>16 r8 <bassdrum acousticsnare ridecymbala>32~ <bassdrum acousticsnare ridecymbala>32 r8 ridecymbala16 r32 r16. <acousticsnare ridecymbala>16 r16. r32 <bassdrum acousticsnare ridecymbala>16 r8 r32 |
  <bassdrum himidtom>16 r8. r8. closedhihat16 r8 r32 <bassdrum crashcymbala>16 r32 r4 |
  r2. <bassdrum lowfloortom>16 r8. |
  % Measure 73
  R1 |
}

partFourTwo = \drummode {
  % Measure 1
  s1*19 |
  bassdrum32 <bassdrum closedhihat>16 s8 s32 s2. |
  s2 acousticsnare32 acousticsnare16 s8 s32 s4 |
  s1*31 |
  <bassdrum openhihat>16 s8. s2. |
  s1*20 |
}

partFive = \fixed c' {
  % Measure 1
  R1*2 |
  r4 <b d' fis' b'>8. <b d' fis' b'>16 <b d' fis' b'>8 <b d' fis' b'>8~ <b d' fis' b'>8 r8 |
  r4 <b d' fis' b'>8. <b d' fis' b'>16 <b d' fis' b'>8 <b d' fis' b'>8~ <b d' fis' b'>8 <b d' fis' b'>8 |
  r4. r16 <b d' fis' b'>16 <b d' fis' b'>8 <b d' fis' b'>8 r4 |
  <b d' fis' b'>8 r8 <b d' fis' b'>8 r16 <b d' fis' b'>16 <b d' fis' b'>8 <b d' fis' b'>8 r4 |
  R1*67 |
}

partSix = \fixed c' {
  % Measure 1
  R1*20 |
  r32 <b d'>16 <a cis'>16 b16 <a cis'>32~ <a cis'>32 <b d'>16 <a cis'>32 <fis b>16 <a cis'>16 <b d'>16 <a cis'>16 <b fis'>16 <a cis'>16 <b d'>16 <a cis'>16 <fis b>16 <a cis'>16 |
  <b d'>4.~ <b d'>32 <a cis'>16.~ <a cis'>32 <b d'>8.~ <b d'>32~ <b d'>4 |
  <b d'>16 <a cis'>16 <fis b>16 <a cis'>16 <b d'>16 <a cis'>16 <fis b>16 <a cis'>16 <b d'>16 <a cis'>16 <fis b>16 <a cis'>16 <b d'>16 <a cis'>16. <fis b>16 <a cis'>32~ |
  <a cis'>32 <e cis'>8 <e a'>16.~ <e a'>8 d8 <e a>2 |
  % Measure 25
  R1*49 |
}

partSeven = \fixed c' {
  % Measure 1
  R1*35 |
  r2 b8 fis'8 e'8 d'8 |
  b2 d'8 fis'8~ fis'4~ |
  fis'32 b8.~ b32~ b4 fis'8 fis'8 e'8 d'8 |
  b1 |
  e'2~ e'8 fis'8 e'8 d'8 |
  % Measure 41
  fis'1 |
  fis'1 |
  fis'1 |
  b,2~ b,32 b,8.~ b,32~ b,4~ |
  b,32 b16 a16 b16 a32~ a32 b16 a16 fis16 a32~ a32 b16 a16 b16 a32~ a32 b16 a16 b16 a32~ |
  a32 b8.~ b32~ b8~ b32 a16.~ a32 b8.~ b32~ b4 |
  b16 a16 fis16 a16 b16 a16 fis16 a16 b16 a16 fis16 a16 b16 a16 fis16 a16 |
  e4.~ e32 d16.~ d32 e8.~ e32~ e4 |
  % Measure 49
  r4. a8 b8 d'8 b8 a8 |
  fis4 fis8~ fis32 a16.~ a32 d8 b,16. b,8 b,8~ |
  b,32 r8. r32 r2. |
  R1*22 |
}

partEightOne = \fixed c' {
  % Measure 1
  R1*44 |
  r32 <d fis b>8.~ <d fis b>32~ <d fis b>2.~ |
  <d fis b>32 <d fis>8.~ <d fis>32~ <d fis>2. |
  b16 a16 fis16 a16 b16 a16 fis16 a16 b16 a16 fis16 a16 b16 a16 fis16 a16 |
  e4.~ e32 d16.~ d32 e8.~ e32~ e4 |
  % Measure 49
  R1*25 |
}

partEightTwo = \fixed c' {
  % Measure 1
  s1*45 |
  s32 b8.~ b32~ b2 b4 |
  s1*27 |
}

% Playback from the source timing.
playbackOne = \fixed c' {
  s1*8963/1920 b1*17/128 b1*127/960 a1*17/128
  fis1*127/960 b1*509/1920 a1*41/320 fis1*127/960 b1*41/320 b1*41/160
  a1*41/320 b1*983/1920 b1*41/160
  b1*119/1920 a1*127/1920 fis1*119/960 b1*491/1920 fis1*41/320 fis1*41/320 e1*41/320 e1*41/160
  d1*41/320 e1*41/160 s1*41/160 fis1*517/1920
  fis1*41/320 a1*41/320 b1*41/160 b1*41/320 a1*49/384 fis1*41/320 fis1*167/640
  a1*41/320 d1*25/48 fis1*167/640
  fis1*89/480 cis'1*59/960 fis1*41/80 b,1*121/480
  b,1*79/640 a,1*79/640 b,1*119/960 b,1*79/640 s1*121/480 b1*491/1920
  a1*263/1920 fis1*119/960 b1*161/640 gis1*119/960 fis1*41/320 b1*3/8
  a1*119/960 b1*41/320 e'1*79/640 d'1*41/320 e'1*79/640 b1*95/384
  b1*119/1920 a1*119/1920 fis1*79/640 b1*263/1920 a'1*119/960 fis'1*79/640 fis'1*79/640 e'1*229/1920
  e'1*119/960 e'1*229/1920 cis'1*79/640 e'1*185/384 fis1*233/960
  fis1*79/640 a'1*229/1920 b1*95/384 cis'1*17/128 a1*79/640 fis1*479/960
  d1*959/1920 fis1*79/640 fis1*79/640
  fis1*119/960 fis1*79/640 fis1*41/320 fis1*119/960 fis1*79/640 d'1*119/960 d'1*59/1920 b1*95/128
  s1*2633/320 b1*127/960 b1*229/1920
  a1*25/192 fis1*39/320 b1*79/320 a1*41/320 fis1*119/960 b1*79/640 b,1*161/640
  s1*1/1920 a1*79/640 b1*161/640 s1*121/480 b1*233/960
  b1*17/240 a1*11/192 fis1*119/1920 s1*59/960 b1*41/160 s1*17/1920 fis1*229/1920 fis1*119/960
  e1*41/320 e1*41/320
  s1*79/640 d1*79/640 e1*53/480 s1*73/192 fis1*161/640
  fis1*127/960 a1*41/320 b1*41/320 s1*53/480 b1*41/320 a1*41/320 fis1*41/320 fis1*41/320
  s1*263/1920 a1*229/1920 d1*41/320 s1*721/1920 fis1*491/1920
  fis1*59/320 cis'1*7/120 s1*13/960 fis1*119/960 s1*89/240 b,1*79/640
  s1*119/960 b,1*79/640 a,1*119/960 b,1*79/640 b,1*119/960 s1*233/960 b1*241/960
  a1*239/1920 fis1*119/1920 s1*59/960 b,1*41/160 gis1*17/160 fis1*41/320 b,1*491/1920
  s1*53/480 a1*41/320 b1*41/320 s1*17/640 e'1*13/128 d1*41/320 s1*11/640 e'1*17/160
  b,1*95/384
  b,1*13/192 a1*29/480 fis1*127/1920 s1*119/1920 b,1*41/320 a1*41/320 fis1*233/1920 fis1*5/48
  e1*19/160 e1*119/960
  e1*67/480 cis1*69/640 e1*41/320 s1*89/240 fis1*95/384
  fis1*41/320 a1*53/480 b1*41/320 s1*131/960 cis'1*221/1920 a1*41/320 fis1*25/96
  s1*95/384 d1*119/960 s1*89/240 fis1*233/1920 fis1*233/1920
  s1*3/640 fis1*229/1920 fis1*79/640 s1*3/640 fis1*79/640 fis1*119/960 fis1*19/160 d1*119/960
  b,1*79/640
  s1*5563/640 b1*233/1920 b1*121/960 a1*229/1920
  fis1*229/1920 b,1*41/320 s1*41/320 a1*41/320 fis1*41/320 b1*41/320 b1*49/384
  s1*41/320 a1*41/320 b1*53/480 s1*123/320 b1*41/320 s1*41/320 b1*103/1920 a1*121/1920
  s1*11/960 fis1*79/640 b1*229/960 fis1*241/1920 fis1*121/960 s1*1/1920 e1*29/240 e1*121/480
  s1*1/480 d1*119/960 e1*41/320 s1*3/8 fis1*121/480 fis1*79/640
  a1*119/960 b1*161/640 b1*229/1920 a1*41/320 fis1*41/320 fis1*41/320
  s1*41/320 a1*59/960 s1*119/1920 d1*41/320 s1*243/640 fis1*121/480 fis1*79/640
  s1*119/1920 cis1*119/1920 fis1*79/640 s1*243/640 b,1*119/960 s1*79/640 b,1*119/960
  a,1*79/640 b,1*119/960 b,1*79/640 s1*95/384 b1*161/640 a1*41/320
  fis1*119/960 b1*161/640 s1*1/240 gis1*39/320 s1*1/480 fis1*79/640 b1*29/160
  s1*191/960 a1*127/960 b1*41/320 e'1*11/96 d'1*221/1920 e'1*127/960 b1*95/384 b1*31/640
  a1*1/15
  fis1*127/1920 s1*127/1920 b1*199/1920 a'1*81/640 fis1*25/192 s1*21/640 fis1*247/1920 s1*7/1920 e1*29/320
  e1*25/192 s1*17/384 e1*7/96
  cis1*233/1920 s1*17/960 e1*79/640 s1*713/1920 fis1*95/384 fis1*79/640
  a'1*79/640 b1*467/1920 cis'1*41/320 a1*79/640 fis1*95/384
  s1*161/640 d1*221/1920 s1*17/1920 d1*763/1920 fis1*187/1920 fis1*49/384 s1*17/384 fis1*17/128
  fis1*263/1920 fis1*127/960 fis1*99/640 d'1*23/192 d1*21/640 b,1*19/192 b,1*13/64 b,1*43/128
  b,1*263/960 s1*593/1920 fis1*721/1920
  fis1*89/480 fis1*89/480 fis1*89/480 fis1*713/1920
  fis1*91/480 b1*433/1920 b1*277/640
  a1*449/1920 b1*359/320 s1*967/1920
}

playbackTwoOne = \fixed c' {
  s1*941/1920 <b, b>1*17/128 s1*127/1920 b1*59/1920 b1*17/480 b1*127/1920 s1*127/1920 d'1*17/128
  b1*127/960 a1*263/1920 fis1*17/128 e1*127/960 <fis, ais, cis fis>1*41/320 s1*127/1920 fis1*59/1920 fis1*17/480
  fis1*119/1920 s1*127/1920 a1*41/320
  fis1*41/320 e1*127/960 d1*41/320 cis1*17/128 b,,1*31/60
  b,,1*1001/1920 b,,1*339/640
  b,,1*243/640 <b,, fis, b, d fis>1*41/320 b,,1*509/1920 <b,, fis, b, d fis>1*191/960
  <b,, fis, b, d fis>1*127/1920 <b,, fis, b, d fis>1*127/960 <b,, fis, b, d fis>1*17/128 b,,1*41/320 b,,1*127/960 <b,, fis, b, d fis>1*41/160 <b,, fis, b, d fis>1*373/1920
  <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*41/320 b,,1*41/320 b,,1*49/384 b,,1*41/160
  <b, d fis b>1*41/320 s1*119/1920 <b, d fis b>1*119/1920 <b, d fis b>1*41/320 <b, d fis b>1*49/384 <b, d fis b>1*41/320 <b, d fis b>1*41/320 <a,, e, a, cis e a>1*41/160
  <a,, e, a, cis e a>1*41/320 s1*127/1920 <a,, e, a, cis e a>1*119/1920 <a,, e, a, cis e a>1*41/320 <a,, e, a, cis e a>1*41/320 <a,, e, a, cis e a>1*41/320 <g,, d, g, b, d g>1*41/320 <d, a, d fis>1*517/1920
  <d, a, d fis>1*41/320 <d, a, d fis>1*127/1920 <d, a, d fis>1*119/1920 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*41/320 s1*491/1920 <d, a, d fis>1*167/640
  <d, a, d fis>1*41/320 <d, a, d fis>1*127/1920 <d, a, d fis>1*119/1920 <b,, fis, b, d fis>1*127/960 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*127/960 <d, a, d fis>1*167/640
  <d, a, d fis>1*89/480 <fis, ais, cis fis>1*59/960 <fis, ais, cis fis>1*41/320 <fis, ais, cis fis>1*41/320 <fis, ais, cis e fis>1*41/320 <fis, ais, cis d fis>1*41/320 <b,, fis, b, d fis>1*121/480
  <b,, fis, b, d fis>1*89/480 <b,, fis, b, d fis>1*59/960 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis fis'>1*79/640 <b,, fis, b, d fis e'>1*119/960 <b,, fis, b, d fis d'>1*41/320 <b,, fis, b, d fis b>1*491/1920
  <b,, fis, b, d fis>1*191/960 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*41/320 <b,, fis, b, cis d fis>1*119/960 <b,, fis, b, cis d fis>1*41/320 <b,, fis, b, d fis>1*161/640
  <b,, fis, b, d fis>1*89/480 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d e fis>1*79/640 <b,, fis, b, d fis>1*95/384
  <b,, fis, b, d fis>1*119/640 <b,, fis, b, d fis>1*59/960 <b,, fis, b, d fis>1*263/1920 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*79/640 <a,, e, a, cis e>1*467/1920
  <a,, e, a, cis e>1*29/160 <a,, e, a, cis e>1*59/960 <a,, e, a, cis e>1*229/1920 <a,, e, a, cis e>1*229/1920 <a,, e, a, cis e>1*119/960 <a,, e, a, cis e>1*229/1920 <d, a, d fis>1*233/960
  <d, a, d fis>1*29/160 <d, a, d fis>1*59/960 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*17/128 <b,, fis, b, d fis>1*79/640 <d, a, d fis>1*41/320 <d, a, d fis>1*79/640
  <d, a, d fis>1*119/960 <d, a, d fis>1*79/640 <d, a, d fis>1*119/960 <d, a, d fis>1*41/320 <d, a, d fis>1*79/640 <d, a, d fis>1*119/960 <d, a, d fis>1*79/640 <d, a, d fis>1*79/640
  <d, a, d fis>1*119/960 <d, a, d fis>1*79/640 <d, a, d fis>1*41/320 <d, a, d fis>1*119/960 <d, a, d fis>1*79/640 <d, a, d fis>1*119/960 <b,, fis, b, d fis>1*59/1920 <b,, fis, b, d fis>1*95/384
  <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*79/640 s1*79/640 <b,, fis, b, d fis>1*95/384
  <b,, fis, b, d fis>1*95/384 s1*41/320 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*79/320 <b,, fis, b, d fis>1*167/640
  <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*41/320
  <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*59/960 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*49/384 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*41/320
  <a,, e, a, cis e>1*79/640
  <a,, e, a, cis e>1*119/1920 <a,, e, a, cis e>1*119/1920 <a,, e, a, cis e>1*79/640 <a,, e, a, cis e>1*119/960 s1*79/640 <a,, e, a, cis e>1*79/640 <a,, e, a, cis e>1*119/960 s1*79/640 <d, a, d fis>1*41/320
  s1*41/320 <d, a, d fis>1*119/960 a1*41/320 b1*79/640 <b,, fis, b, d fis d'>1*79/640 <b,, fis, b, d fis b>1*119/960 a1*79/640 <d, a, d fis>1*41/320
  s1*41/320 <d, a, d fis>1*41/320 a1*95/384 d1*79/640 d1*119/960 b,1*79/640 f1*119/960
  f1*79/640 d,1*119/960 f1*79/320 fis1*119/960 fis1*161/640 b,1*95/384
  b,1*119/960 b,1*79/640 b,1*79/640 b,1*119/960 b,1*233/960 <b,, fis, b, d fis b>1*121/480
  <b,, fis, b, d fis b>1*89/480 <b,, fis, b, d fis b>1*127/1920 <b,, fis, b, d fis b>1*79/640 <b,, fis, b, d fis b>1*119/960 <b,, fis, b, d fis b>1*41/320 <b,, fis, b, d fis b>1*79/640 <b,, fis, b, d fis b>1*95/384
  <b,, fis, b, d fis b>1*89/480 <b,, fis, b, d fis b>1*119/1920 <b,, fis, b, d fis b>1*41/320 <b,, fis, b, d fis b>1*79/640 <b,, fis, b, d fis b>1*119/960 <b,, fis, b, d fis b>1*79/640 <b,, fis, b, d fis b>1*167/640
  <b,, fis, b, d fis b>1*91/480 <b,, fis, b, d fis b>1*119/1920 <b,, fis, b, d fis b>1*79/640 <b,, fis, b, d fis b>1*41/320 <b,, fis, b, d fis b>1*119/960 <b,, fis, b, d fis b>1*41/320 <a,, e, a, cis e a>1*95/384
  <a,, e, a, cis e a>1*91/480 <a,, e, a, cis e a>1*119/1920 <a,, e, a, cis e a>1*41/320 <a,, e, a, cis e a>1*79/640 <a,, e, a, cis e a>1*41/320 <a,, e, a, cis e a>1*119/960 <d, a, d fis>1*25/96
  <d, a, d fis>1*79/640 <d, a, d fis>1*119/1920 <d, a, d fis>1*119/1920 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*79/640 <d, a, d fis>1*161/640
  <d, a, d fis>1*119/960 <d, a, d fis>1*119/1920 <d, a, d fis>1*127/1920 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*79/640 <d, a, d fis>1*41/160
  <d, a, d fis>1*41/320 <d, a, d fis>1*3/40 <d, a, d fis>1*119/1920 <d, a, d fis>1*79/640 <fis, ais, cis fis>1*119/960 <fis, ais, cis fis>1*19/160 <fis, ais, cis fis>1*119/960 <b,, fis, b, d fis>1*95/384
  <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*229/1920 <b,, fis, b, d fis>1*95/384
  <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*509/1920 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*95/384
  <b,, fis, b, d fis>1*89/480 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*95/384
  <b,, fis, b, d fis>1*89/480 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*79/320 <a,, e, a, cis e>1*95/384
  <a,, e, a, cis e>1*89/480 <a,, e, a, cis e>1*119/1920 <a,, e, a, cis e>1*229/1920 <a,, e, a, cis e>1*119/960 <a,, e, a, cis e>1*79/640 <a,, e, a, cis e>1*79/640 <d, a, d fis>1*95/384
  <d, a, d fis>1*119/640 <d, a, d fis>1*59/960 <d, a, d fis>1*119/960 <d, a, d fis>1*79/640 <d, a, d fis>1*119/960 <d, a, d fis>1*79/640 <d, a, d fis>1*161/640
  <d, a, d fis>1*119/640 <d, a, d fis>1*59/960 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/960 <g,, d, g, b, d g>1*79/640 <d, a, d fis>1*95/384
  <d, a, d fis>1*89/480 <d, a, d fis>1*119/1920 <d, a, d fis>1*79/640 <fis,, cis, fis, ais, cis fis>1*119/960 <fis,, cis, fis, ais, cis fis>1*79/640 <fis,, cis, fis, ais, cis fis>1*119/960 <b,, fis, b, d fis>1*79/320
  <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*119/1920 <b,, fis, b, d fis>1*59/960 s1*119/960 <b,, fis, b, d fis>1*229/1920 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*233/960
  <b,, fis, b, d fis>1*233/960 s1*119/960 <b,, fis, b, d fis>1*229/1920 <b,, fis, b, d fis>1*79/640 s1*229/1920 <b,, fis, b, d fis>1*467/1920
  <b,, fis, b, d fis>1*233/960 s1*11/96 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*95/384 <b,, fis, b, d fis>1*95/384
  <b,, fis, b, d fis>1*95/384 s1*79/640 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*95/384 <a,, e, a, cis e>1*95/384 <a,, e, a, cis e>1*95/384
  s1*79/640 <a,, e, a, cis e>1*119/960 <a,, e, a, cis e>1*229/1920 <a,, e, a, cis e>1*119/1920 <a,, e, a, cis e>1*59/960 <d, a, d fis>1*119/960 <d, a, d fis>1*59/960 <d, a, d fis>1*119/1920
  <d, a, d fis>1*119/960
  <d, a, d fis>1*59/960 <d, a, d fis>1*119/1920 <d, a, d fis>1*119/960 <d, a, d fis>1*79/640 <d, a, d fis>1*79/640 <d, a, d fis>1*119/1920 <d, a, d fis>1*11/192 <d, a, d fis>1*119/960
  <d, a, d fis>1*119/1920 <d, a, d fis>1*59/960 <d, a, d fis>1*119/960
  <d, a, d fis>1*59/960 <d, a, d fis>1*119/1920 <d, a, d fis>1*119/960 <d, a, d fis>1*79/640 <d, a, d fis>1*229/1920 <d, a, d fis>1*79/640 <d, a, d fis>1*95/384 <d, a, d fis>1*119/960
  fis1*233/960 <fis, cis fis>1*229/1920 <fis, cis fis>1*229/1920 <d, fis>1*79/640 <b,, fis, b,>1*229/960 <b,, fis, b,>1*119/960
  a,1*11/192 <fis, b,>1*29/160 b,1*11/30 s1*79/320 <d, a, d fis>1*263/1920
  s1*119/1920 <fis, b, d fis>1*17/320 <fis, b, d fis>1*79/640 <fis, b, d fis>1*121/480 <fis, b, d fis>1*41/320 b,,1*161/640 <fis, b, d fis>1*79/640
  s1*119/1920 <fis, b, d fis>1*119/1920 <fis, b, d fis>1*41/320 <fis, b, d fis>1*161/640 <fis, b, d fis>1*119/960 b,,1*161/640 <fis, b, d fis>1*41/320
  s1*119/1920 <fis, b, d fis>1*59/960 <fis, b, d fis>1*119/960 <fis, b, d fis>1*79/640 <fis, b, d fis>1*119/960 <fis, b, d fis>1*49/384 <a,, e, a, cis e>1*95/384 <a,, e, a, cis e>1*119/960
  d1*79/640 <a,, e, a, cis e>1*41/320 <a,, e, a, cis e>1*119/960 <a,, e, a, cis e>1*79/640 <a,, e, a, cis e>1*79/640 <d, a, d fis>1*121/480 <d, a, d fis>1*41/320
  <d, a, d fis>1*59/960 <d, a, d fis>1*119/1920 b1*121/480 b1*161/640 <d, a, d fis>1*161/640 <d, a, d fis>1*41/320
  a1*119/960 <d, a, d fis b>1*41/320 <d, a, d fis>1*79/640 <d, a, b, d fis>1*79/640 <d, g, a, d fis>1*41/320 <d, a, d fis>1*121/480 <d, a, d fis>1*79/640
  <d, a, d fis>1*119/1920 <d, a, d fis cis' e'>1*127/1920 <d, a, d fis cis' e'>1*119/960 <d, a, cis d fis>1*49/384 <d, a, cis d fis>1*119/960 <d, g, a, d fis>1*79/640 <b,, fis, b, d fis>1*95/384 <b,, fis, b, d fis>1*95/384
  <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis fis'>1*79/640 <b,, fis, b, d fis e'>1*79/640 <b,, fis, b, d fis d'>1*119/960 b1*65/128
  <b,, fis, b, d fis b>1*41/320 <b,, fis, b, d fis d'>1*41/320 cis'1*41/160 <b,, fis, b, d fis b>1*509/1920 <b,, fis, b, d fis b>1*89/480
  <b,, fis, b, d fis b>1*59/960 <b,, fis, b, d fis b>1*119/960 <b,, fis, b, d fis b>1*79/640 <b,, fis, b, d fis b>1*119/960 <b,, fis, b, d fis b>1*79/640 <b,, fis, b, d fis b>1*95/384 <b,, fis, b, d fis b>1*89/480
  <b,, fis, b, d fis b>1*119/1920 <b,, fis, b, d fis b>1*79/640 <b,, fis, b, d fis b>1*119/960 <b,, fis, b, d fis b>1*79/640 <b,, fis, b, d fis b>1*119/960 <a,, e, a, cis e a>1*161/640 <a,, e, a, cis e a>1*233/960
  <a,, e, a, cis e a>1*119/960 <a,, e, a, cis e a fis'>1*79/640 <a,, e, a, cis e a e'>1*119/960 <a,, e, a, cis e a d'>1*79/640 <d, a, d fis>1*95/384 <d, a, d fis>1*119/960
  <d, a, d fis>1*79/640 b1*95/192 fis'1*65/64
  <d, a, d fis>1*517/1920 <d, a, d fis>1*13/64
  <d, a, d fis>1*1/15 <d, a, d fis>1*127/960 <d, fis, ais, cis d fis>1*263/1920 <d, fis, ais, cis d fis>1*127/960 <d, fis, ais, cis d fis>1*263/1920 <b,, fis, b, d fis b>1*259/960
  b1*517/1920 <b,, fis, b, d fis>1*127/960 <b,, fis, b, d fis>1*17/120 <b,, fis, b, d fis>1*93/640 <b,, fis, b, d fis>1*157/960 <d, a, d fis>1*721/1920
  <d, a, d fis>1*89/480 <d, a, d fis>1*89/480 <fis,, cis, fis, ais, cis fis>1*89/480 <fis,, cis, fis, ais, cis fis>1*713/1920
  <fis,, cis, fis, ais, cis fis>1*91/480 <b,, fis, b, d fis>1*79/120
  <a,, e, a, cis e>1*449/1920 <b,, fis, b, d fis>1*359/320
  <b,, fis, b, d fis>1*967/1920
}

playbackTwoTwo = \fixed c' {
  s1*913/320 <b, d fis>1*373/1920
  <b, d fis>1*119/1920 <b, d fis>1*127/960 <b, d fis>1*167/640 s1*377/960 <b, d fis>1*191/960
  <b, d fis>1*127/1920 <b, d fis>1*41/320 <b, d fis>1*161/640
  s1*91661/1920 fis,1*79/640 d,1*467/1920
  s1*6487/1920 <a,, e, a, cis e>1*119/1920 <a,, e, a, cis e>1*59/960
  s1*385/384 <d, a, d fis>1*41/320 <d, a, d fis>1*119/960 <d, a, d fis>1*49/384 <d, a, d fis>1*119/960
  s1*243/640 <d, a, d fis>1*119/1920 <d, a, d fis>1*119/1920
  s1*1597/640 <b,, fis, b, d fis>1*41/160 <b,, fis, b, d fis>1*161/640
  s1*41/160 <b,, fis, b, d fis>1*41/320 <b,, fis, b, d fis>1*41/320
  s1*3341/960 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/960 <b,, fis, b, d fis>1*79/640 <b,, fis, b, d fis>1*119/960 <d, a, d fis>1*95/384 <d, a, d fis>1*41/320
  <d, a, d fis>1*79/640 <b,, fis, b, d fis>1*229/1920 <b,, fis, b, d fis>1*127/960 <b,, fis, b, d fis>1*17/128 <b,, fis, b, d fis>1*127/960
  s1*2587/1920 <b,, fis, b, d fis>1*127/640 <b,, fis, b, d fis>1*17/240 s1*8819/1920
}

playbackThree = \fixed c' {
  s1*941/1920 b,,,1*17/128
  s1*1789/1920 fis,,1*41/320
  s1*1747/1920 b,,,1*291/640
  fis,,1*119/1920 b,,1*127/960 fis,,1*41/320 b,,1*17/128 fis,,1*41/320 b,,1*127/480 b,,,1*191/960
  fis,,1*127/1920 b,,1*41/320 fis,,1*161/640 b,,,1*41/320 b,,,1*509/1920
  s1*191/960 fis,,1*127/1920 b,,1*127/960 fis,,1*17/128 b,,1*41/320 fis,,1*127/960 b,,,1*41/160
  s1*373/1920 fis,,1*119/1920 b,,1*41/320 fis,,1*41/320 b,,,1*41/320 fis,,1*49/384 b,,,1*41/160
  s1*73/384 fis,,1*119/1920 b,,1*41/320 a,,1*49/384 fis,,1*41/320 e,,1*41/320 a,,1*41/160
  s1*373/1920 e,,1*119/1920 a,,1*41/320 g,,1*41/320 fis,,1*41/320 e,,1*41/320 d,,1*517/1920
  s1*373/1920 a,,1*119/1920 b,,1*41/320 a,,1*41/320 fis,,1*41/320 e,,1*49/384 d,,1*167/640
  s1*373/1920 a,,1*119/1920 b,,1*127/960 a,,1*41/320 fis,,1*41/320 e,,1*127/960 d,,1*167/640
  s1*89/480 a,,1*59/960 fis,,1*41/320 e,,1*41/320 d,,1*41/320 cis,,1*41/320 b,,,1*121/480
  s1*89/480 fis,,1*59/960 fis,,1*119/960 a,,1*79/640 b,,1*119/960 a,,1*41/320 b,,1*491/1920
  d,,1*191/960 fis,,1*119/1920 b,,1*79/640 fis,,1*41/320 b,,,1*119/960 fis,,1*41/320 b,,,1*161/640
  s1*89/480 fis,,1*119/1920 b,,1*41/320 fis,,1*79/640 b,,1*41/320 fis,,1*79/640 b,,,1*95/384
  s1*119/640 fis,,1*59/960 b,,1*263/1920 a,,1*119/960 fis,,1*79/640 e,,1*79/640 a,,,1*467/1920
  s1*229/1920 e,,1*79/640 a,,1*229/1920 fis,,1*229/1920 fis,,1*119/960 e,,1*229/1920 d,,1*233/960
  d,,1*233/960 b,,1*119/960 a,,1*79/640 fis,,1*17/128 e,,1*79/640 d,,1*161/640
  s1*119/640 a,,1*59/960 b,,1*119/960 a,,1*41/320 fis,,1*79/640 e,,1*119/960 d,,1*79/320
  s1*119/640 d,,1*59/960 fis,,1*41/320 e,,1*119/960 d,,1*79/640 cis,,1*119/960 b,,,1*59/1920 b,,,1*95/384
  b,,,1*79/640 fis,,1*95/384 d,1*95/384 s1*79/640 b,,,1*95/384
  b,,,1*95/384 s1*41/320 b,,,1*119/960 b,,,1*79/320 b,,,1*167/640
  b,,,1*95/384 s1*41/320 b,,,1*79/640 b,,,1*161/640 b,,,1*121/480
  b,,,1*161/640 s1*119/960 b,,,1*49/384 b,,,1*121/480 a,,,1*95/384
  a,,,1*95/384 s1*79/640 a,,,1*79/640 a,,,1*119/960 s1*79/640 d,,1*41/320
  s1*41/320 d,,1*119/960 s1*161/640 b,,,1*79/640 b,,,1*119/960 s1*79/640 d,,1*41/320
  s1*41/320 d,,1*41/320 s1*95/384 b,,,1*79/640 b,,,1*119/960 s1*79/640 d,,1*119/960
  s1*79/640 d,,1*119/960 s1*79/320 fis,,1*119/960 fis,,1*41/320 s1*79/640 dis,,1*119/960
  s1*79/640 dis,,1*119/960 s1*79/320 fis,,1*119/960 fis,,1*229/1920 dis,,1*79/640 b,,,1*121/480
  b,,,1*89/480 fis,,1*127/1920 b,,1*79/640 fis,,1*119/960 b,,1*41/320 fis,,1*79/640 b,,,1*95/384
  b,,,1*89/480 fis,,1*119/1920 b,,1*41/320 fis,,1*79/640 b,,1*119/960 fis,,1*79/640 b,,,1*167/640
  s1*91/480 fis,,1*119/1920 b,,1*79/640 a,,1*41/320 fis,,1*119/960 e,,1*41/320 a,,1*95/384
  s1*91/480 e,,1*119/1920 a,,1*41/320 g,,1*79/640 fis,,1*41/320 e,,1*119/960 d,,1*25/96
  d,,1*89/480 a,,1*119/1920 b,,1*79/640 a,,1*119/960 fis,,1*41/320 e,,1*79/640 d,,1*161/640
  d,,1*119/640 a,,1*127/1920 b,,1*79/640 a,,1*119/960 fis,,1*41/320 e,,1*79/640 d,,1*147/320
  a,,1*119/1920 fis,,1*79/640 e,,1*119/960 d,,1*19/160 cis,,1*119/960 b,,,1*95/384
  s1*89/480 fis,,1*119/1920 fis,,1*79/640 e,,1*119/960 b,,,1*233/960 b,,,1*95/384
  s1*89/480 fis,,1*119/1920 b,,1*79/640 fis,,1*17/120 b,,1*79/640 fis,,1*79/640 b,,1*713/1920
  s1*59/960 fis,,1*119/1920 b,,1*119/960 fis,,1*79/640 b,,1*79/640 fis,,1*119/960 b,,1*89/240
  s1*119/1920 fis,,1*119/1920 b,,1*79/640 a,,1*119/960 fis,,1*79/320 a,,1*713/1920
  a,,1*59/960 e,,1*119/1920 a,,1*229/1920 g,,1*119/960 fis,,1*79/640 e,,1*79/640 d,,1*95/384
  d,,1*119/640 a,,1*59/960 b,,1*119/960 a,,1*79/640 fis,,1*119/960 e,,1*79/640 d,,1*479/960
  b,,1*119/960 a,,1*79/640 fis,,1*119/960 e,,1*79/640 d,,1*95/384
  d,,1*89/480 b,,1*119/1920 fis,,1*79/640 e,,1*119/960 d,,1*79/640 cis,,1*119/960 b,,,1*89/240
  s1*119/1920 fis,,,1*59/960 a,,,1*119/960 b,,,1*229/1920 a,,,1*79/640 b,,,1*119/960 b,,,1*233/960
  b,,,1*233/960 s1*119/960 b,,,1*229/1920 b,,,1*79/640 s1*229/1920 b,,,1*467/1920
  b,,,1*233/960 s1*11/96 b,,,1*119/960 b,,,1*95/384 b,,,1*95/384
  b,,,1*95/384 s1*79/640 b,,,1*79/640 b,,,1*95/384 a,,,1*95/384 a,,,1*95/384
  s1*79/640 a,,,1*119/960 e,1*233/960 d,,1*95/384 d,,1*95/384
  s1*119/960 b,,,1*79/640 b,,,1*233/960 d,,1*95/384 d,,1*95/384
  s1*119/960 b,,,1*79/640 b,,,1*233/960 d,,1*95/384 d,,1*119/960
  s1*233/960 fis,,1*229/1920 fis,,1*229/1920 s1*79/640 b,,1*229/960 b,,1*119/960
  s1*11/192 fis,1*29/160 fis,,1*79/640 d,,1*467/1920 s1*79/320 d,,1*263/1920
  s1*119/1920 fis,,1*17/320 b,,1*79/640 fis,,1*41/320 b,,,1*119/960 fis,,1*41/320 b,,,1*161/640
  s1*89/480 fis,,1*119/1920 b,,1*41/320 fis,,1*79/640 b,,,1*41/320 fis,,1*119/960 b,,,1*161/640 d,,1*41/320
  s1*119/1920 fis,,1*59/960 b,,1*119/960 a,,1*59/960 b,,1*119/1920 fis,,1*119/960 e,,1*49/384 a,,,1*13/30
  e,,1*59/960 a,,1*41/320 g,,1*119/960 fis,,1*79/640 e,,1*79/640 d,,1*53/120
  a,,1*119/1920 b,,1*73/384 b,,1*119/1920 b,,1*49/384 e,,1*119/960 d,,1*161/640
  s1*73/384 a,,1*119/1920 b,,1*41/320 a,,1*79/640 fis,,1*79/640 e,,1*41/320 d,,1*121/480
  s1*89/480 d,,1*127/1920 fis,,1*119/960 e,,1*49/384 d,,1*119/960 cis,,1*79/640 b,,,1*95/192
  fis,,1*119/960 a,,1*79/640 b,,1*79/640 a,,1*119/960 b,,1*41/160 d,,1*91/480
  fis,,1*119/1920 b,,1*41/320 fis,,1*41/320 b,,,1*41/320 fis,,1*41/320 b,,1*173/384
  fis,,1*59/960 b,,1*119/960 fis,,1*79/640 b,,1*119/960 fis,,1*79/640 b,,,1*277/640
  fis,,1*119/1920 b,,1*79/640 a,,1*119/960 fis,,1*79/640 e,,1*119/960 a,,,1*277/640
  e,,1*59/960 a,,1*119/960 g,,1*79/640 fis,,1*119/960 e,,1*79/640 d,,1*277/640
  a,,1*119/1920 b,,1*79/640 a,,1*119/960 fis,,1*79/640 e,,1*119/960 d,,1*839/1920
  a,,1*119/1920 b,,1*229/1920 a,,1*127/960 fis,,1*17/128 e,,1*127/960 d,,1*517/1920
  s1*13/64 b,,1*1/15 fis,,1*127/960 e,,1*263/1920 d,,1*127/960 cis,,1*263/1920 b,,,1*259/960
  s1*127/640 d,,1*17/240 fis,,1*127/960 a,,1*17/120 fis,,1*93/640 a,,1*157/960 d,,1*721/1920
  d,,1*89/480 d,,1*89/480 fis,,1*89/480 fis,,1*713/1920
  fis,,1*91/480 b,,1*433/1920 b,,1*277/640
  a,,1*449/1920 b,,1*359/320
  b,,1*967/1920
}

playbackFour = \drummode {
  s1*941/1920 <acousticsnare highfloortom>1*1/128
  s1*2029/1920 <acousticsnare highfloortom>1*1/128
  s1*989/960 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*239/1920 <acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128
  s1*7/120 acousticsnare1*1/128 s1*13/240 closedhihat1*1/128 s1*239/1920 <acousticsnare closedhihat>1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128
  s1*1/8 <bassdrum closedhihat>1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*239/1920 closedhihat1*1/128 s1*239/1920 <acousticsnare closedhihat>1*1/128
  s1*1/8 closedhihat1*1/128 s1*7/120 acousticsnare1*1/128 s1*7/120 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*39/160 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*1/8 closedhihat1*1/128 s1*239/1920 <acousticsnare closedhihat>1*1/128
  s1*1/8 closedhihat1*1/128 s1*239/1920 closedhihat1*1/128 s1*239/1920 <acousticsnare closedhihat>1*1/128 s1*1/8 closedhihat1*1/128
  s1*77/640 closedhihat1*1/128 s1*239/1920 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*77/640 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128
  s1*77/640 closedhihat1*1/128 s1*23/192 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128
  s1*77/640 <acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*223/1920 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*23/192 closedhihat1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128
  s1*77/640 <acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*77/640 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128
  s1*251/960 tambourine1*1/128 s1*77/640 tambourine1*1/128 s1*241/640 tambourine1*1/128 s1*77/640 tambourine1*1/128
  s1*23/192 tambourine1*1/128
  s1*81/320 tambourine1*1/128 s1*77/640 tambourine1*1/128 s1*731/1920 tambourine1*1/128 s1*77/640 tambourine1*1/128
  s1*239/1920 tambourine1*1/128
  s1*81/320 <acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128 s1*103/1920 <bassdrum closedhihat>1*1/128
  s1*77/640 <acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*77/640 <bassdrum acousticsnare closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128
  s1*103/1920 <bassdrum closedhihat>1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 <acousticsnare himidtom>1*1/128 s1*13/240 himidtom1*1/128
  s1*13/240 himidtom1*1/128 s1*103/1920 himidtom1*1/128 s1*113/1920 <bassdrum closedhihat>1*1/128
  s1*119/480 <bassdrum closedhihat>1*1/128 s1*31/240 openhihat1*1/128 s1*223/1920 openhihat1*1/128 s1*37/320 <acousticsnare openhihat>1*1/128
  s1*77/640 openhihat1*1/128 s1*223/1920 <bassdrum openhihat>1*1/128 s1*77/640 <bassdrum openhihat>1*1/128
  s1*37/320 openhihat1*1/128 s1*77/640 <acousticsnare openhihat>1*1/128 s1*37/320 openhihat1*1/128 s1*223/1920 openhihat1*1/128
  s1*77/640 <acousticsnare openhihat>1*1/128 s1*37/320 openhihat1*1/128 s1*77/640 <bassdrum openhihat>1*1/128 s1*37/320 <bassdrum openhihat>1*1/128
  s1*223/1920 openhihat1*1/128 s1*37/320 <acousticsnare openhihat>1*1/128 s1*223/1920 openhihat1*1/128 s1*37/320 openhihat1*1/128
  s1*31/240 ridecymbala1*1/128 s1*13/240 ridecymbala1*1/128 s1*13/240 ridecymbala1*1/128 s1*37/320 ridecymbala1*1/128
  s1*37/320 <bassdrum ridecymbala>1*1/128
  s1*107/960 ridecymbala1*1/128 s1*223/1920 <acousticsnare ridecymbala>1*1/128 s1*107/960 <bassdrum ridecymbala>1*1/128 s1*37/320 <bassdrum acousticsnare ridecymbala>1*1/128
  s1*107/960 <bassdrum acousticsnare ridecymbala>1*1/128 s1*107/960 <bassdrum acousticsnare ridecymbala>1*1/128 s1*223/1920 <bassdrum acousticsnare ridecymbala>1*1/128 s1*19/384 acousticsnare1*1/128
  s1*13/240 <bassdrum ridecymbala>1*1/128
  s1*107/960 ridecymbala1*1/128 s1*37/320 <bassdrum acousticsnare ridecymbala>1*1/128 s1*37/320 ridecymbala1*1/128 s1*1/20 ridecymbala1*1/128
  s1*103/1920 <bassdrum ridecymbala>1*1/128 s1*223/1920 <acousticsnare ridecymbala>1*1/128 s1*13/240 ridecymbala1*1/128 s1*103/1920 ridecymbala1*1/128
  s1*1/8 ridecymbala1*1/128 s1*37/320 <bassdrum ridecymbala>1*1/128 s1*77/640 ridecymbala1*1/128
  s1*37/320 <bassdrum acousticsnare ridecymbala>1*1/128 s1*223/1920 ridecymbala1*1/128 s1*13/240 ridecymbala1*1/128 s1*103/1920 ridecymbala1*1/128
  s1*223/1920 <acousticsnare ridecymbala>1*1/128 s1*77/640 ridecymbala1*1/128 s1*37/320 <bassdrum acousticsnare ridecymbala>1*1/128 s1*223/1920 <bassdrum ridecymbala>1*1/128
  s1*37/320 ridecymbala1*1/128
  s1*37/320 <bassdrum acousticsnare ridecymbala>1*1/128 s1*223/1920 ridecymbala1*1/128 s1*13/240 ridecymbala1*1/128 s1*103/1920 ridecymbala1*1/128
  s1*77/640 <acousticsnare ridecymbala>1*1/128 s1*223/1920 ridecymbala1*1/128 s1*37/320 <bassdrum ridecymbala>1*1/128 s1*223/1920 <bassdrum ridecymbala>1*1/128
  s1*11/480 <bassdrum closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 acousticsnare1*1/128 s1*13/240 acousticsnare1*1/128
  s1*13/240 acousticsnare1*1/128 s1*103/1920 acousticsnare1*1/128 s1*13/240 acousticsnare1*1/128 s1*223/1920 acousticsnare1*1/128
  s1*37/320 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*103/1920 acousticsnare1*1/128
  s1*3/128 acousticsnare1*1/128 s1*11/480 <acousticsnare closedhihat>1*1/128 s1*77/640 <bassdrum acousticsnare closedhihat>1*1/128 s1*223/1920 <bassdrum acousticsnare closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*1/8 <bassdrum closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 closedhihat1*1/128
  s1*77/640 <acousticsnare closedhihat>1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*223/1920 <bassdrum acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*103/1920 acousticsnare1*1/128
  s1*13/240 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*23/192 <bassdrum acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*77/640 <bassdrum closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*223/1920 <bassdrum acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*7/120 acousticsnare1*1/128
  s1*13/240 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <bassdrum closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128
  s1*7/120 acousticsnare1*1/128 s1*107/960 acousticsnare1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*103/1920 closedhihat1*1/128
  s1*13/240 <acousticsnare closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128
  s1*13/240 <acousticsnare closedhihat>1*1/128 s1*103/1920 <bassdrum closedhihat>1*1/128
  s1*223/1920 openhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 himidtom1*1/128
  s1*13/240 acousticsnare1*1/128 s1*103/1920 acousticsnare1*1/128 s1*13/240 acousticsnare1*1/128 s1*13/240 himidtom1*1/128
  s1*107/960 lowfloortom1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*77/640 <bassdrum acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*77/640 closedhihat1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*77/640 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*37/320 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128
  s1*31/240 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*23/192 closedhihat1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*223/1920 closedhihat1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*23/192 closedhihat1*1/128 s1*223/1920 closedhihat1*1/128
  s1*77/640 <acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*223/1920 <bassdrum acousticsnare closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*31/240 <acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128
  s1*13/240 <bassdrum closedhihat>1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128
  s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128
  s1*7/120 <bassdrum closedhihat>1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128
  s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*31/240 <bassdrum closedhihat>1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*71/640 closedhihat1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128
  s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 acousticsnare1*1/128 s1*103/1920 acousticsnare1*1/128 s1*13/240 acousticsnare1*1/128
  s1*13/240 acousticsnare1*1/128 s1*19/384 <bassdrum closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*223/1920 <bassdrum acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128 s1*257/1920 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*103/1920 acousticsnare1*1/128
  s1*13/240 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128
  s1*223/1920 <bassdrum closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128
  s1*13/240 closedhihat1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*153/640 <bassdrum closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*107/960 <acousticsnare closedhihat>1*1/128
  s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128 s1*103/1920 <bassdrum closedhihat>1*1/128
  s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128
  s1*39/160 <acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128
  s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*37/320 closedhihat1*1/128
  s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128
  s1*107/960 <acousticsnare closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*13/240 acousticsnare1*1/128 s1*13/240 <bassdrum closedhihat>1*1/128
  s1*107/960 closedhihat1*1/128
  s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128 s1*107/960 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128 s1*103/1920 closedhihat1*1/128
  s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*107/960 <acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*107/960 <bassdrum closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128
  s1*107/960 <bassdrum acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128 s1*19/384 closedhihat1*1/128
  s1*41/384 <bassdrum acousticsnare closedhihat>1*1/128 s1*223/1920 <closedhihat lowtom>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128
  s1*223/1920 <bassdrum acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 closedhihat1*1/128 s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128
  s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*37/320 closedhihat1*1/128 s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128
  s1*107/960 openhihat1*1/128 s1*37/320 <acousticbassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*37/320 <acousticbassdrum acousticsnare closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <acousticbassdrum closedhihat>1*1/128 s1*37/320 <acousticbassdrum closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*107/960 <acousticbassdrum acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*37/320 <acousticbassdrum closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <acousticbassdrum closedhihat>1*1/128 s1*37/320 <acousticbassdrum closedhihat>1*1/128
  s1*107/960 closedhihat1*1/128 s1*37/320 <acousticbassdrum acousticsnare closedhihat>1*1/128 s1*23/96 <acousticsnare openhihat>1*1/128
  s1*223/1920 openhihat1*1/128 s1*103/1920 acousticsnare1*1/128 s1*13/240 <acousticsnare openhihat>1*1/128 s1*107/960 <bassdrum openhihat>1*1/128
  s1*107/960 <bassdrum openhihat>1*1/128 s1*107/960 openhihat1*1/128 s1*37/320 <bassdrum acousticsnare openhihat>1*1/128 s1*107/960 openhihat1*1/128
  s1*107/960 <acousticsnare openhihat>1*1/128
  s1*223/1920 <bassdrum openhihat>1*1/128 s1*19/384 acousticsnare1*1/128 s1*13/240 <acousticsnare openhihat>1*1/128 s1*107/960 <acousticsnare openhihat>1*1/128
  s1*37/320 <bassdrum himidtom>1*1/128 s1*31/960 himidtom1*1/128 s1*61/1920 himidtom1*1/128 s1*7/192 himidtom1*1/128
  s1*61/1920 himidtom1*1/128 s1*61/1920 himidtom1*1/128 s1*31/960 <bassdrum openhihat>1*1/128 s1*37/320 openhihat1*1/128
  s1*37/320 <bassdrum openhihat>1*1/128
  s1*31/240 closedhihat1*1/128 s1*103/960 <bassdrum closedhihat>1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*223/1920 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128 s1*37/320 closedhihat1*1/128
  s1*77/640 <bassdrum closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*23/192 closedhihat1*1/128 s1*223/1920 <bassdrum acousticsnare closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128
  s1*223/1920 <bassdrum closedhihat>1*1/128 s1*23/192 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128 s1*103/1920 <bassdrum closedhihat>1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128 s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128 s1*77/640 closedhihat1*1/128
  s1*223/1920 <acousticsnare closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*103/1920 acousticsnare1*1/128 s1*13/240 <bassdrum closedhihat>1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*223/1920 <bassdrum closedhihat>1*1/128 s1*23/192 closedhihat1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128 s1*13/240 <bassdrum closedhihat>1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*37/320 <bassdrum closedhihat>1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128 s1*77/640 <bassdrum acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128 s1*7/120 <bassdrum closedhihat>1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128
  s1*23/192 <bassdrum closedhihat>1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 acousticsnare1*1/128
  s1*13/240 acousticsnare1*1/128 s1*103/1920 <bassdrum openhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128
  s1*77/640 <acousticsnare closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*37/320 closedhihat1*1/128 s1*77/640 <acousticsnare closedhihat>1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128
  s1*77/640 <bassdrum closedhihat>1*1/128 s1*77/640 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128 s1*31/240 <acousticsnare closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128 s1*103/1920 <bassdrum closedhihat>1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128
  s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum acousticsnare closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*13/240 acousticsnare1*1/128 s1*13/240 <bassdrum closedhihat>1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*77/640 closedhihat1*1/128
  s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*451/1920 <bassdrum closedhihat>1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128
  s1*37/320 <bassdrum closedhihat>1*1/128 s1*223/1920 closedhihat1*1/128 s1*37/320 <acousticsnare closedhihat>1*1/128
  s1*223/1920 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128
  s1*37/320 closedhihat1*1/128 s1*223/1920 <bassdrum closedhihat>1*1/128 s1*37/320 closedhihat1*1/128 s1*223/1920 <acousticsnare closedhihat>1*1/128
  s1*77/640 closedhihat1*1/128 s1*37/320 <bassdrum closedhihat>1*1/128 s1*107/960 closedhihat1*1/128 s1*239/1920 closedhihat1*1/128
  s1*1/8 <bassdrum closedhihat>1*1/128 s1*239/1920 <bassdrum acousticsnare closedhihat>1*1/128 s1*31/240 closedhihat1*1/128 s1*239/1920 <acousticsnare closedhihat>1*1/128
  s1*1/8 closedhihat1*1/128 s1*1/16 acousticsnare1*1/128 s1*113/1920 <bassdrum closedhihat>1*1/128 s1*239/1920 <acousticsnare closedhihat>1*1/128
  s1*31/240 closedhihat1*1/128 s1*239/1920 <bassdrum closedhihat>1*1/128 s1*31/240 <bassdrum closedhihat>1*1/128 s1*1/8 closedhihat1*1/128
  s1*31/240 <acousticsnare closedhihat>1*1/128 s1*239/1920 closedhihat1*1/128 s1*7/120 acousticsnare1*1/128 s1*121/1920 <bassdrum closedhihat>1*1/128
  s1*239/1920 <acousticsnare closedhihat>1*1/128 s1*257/1920 <acousticsnare ridecymbala>1*1/128 s1*11/80 <bassdrum ridecymbala>1*1/128 s1*299/1920 <bassdrum ridecymbala>1*1/128
  s1*35/192 ridecymbala1*1/128 s1*341/1920 <acousticsnare ridecymbala>1*1/128 s1*341/1920 <acousticsnare ridecymbala>1*1/128 s1*341/1920 <bassdrum acousticsnare ridecymbala>1*1/128
  s1*341/1920 <bassdrum acousticsnare ridecymbala>1*1/128 s1*57/320 ridecymbala1*1/128
  s1*341/1920 <acousticsnare ridecymbala>1*1/128 s1*349/1920 <bassdrum acousticsnare ridecymbala>1*1/128 s1*209/960 <bassdrum himidtom>1*1/128
  s1*17/40 closedhihat1*1/128 s1*217/960 <bassdrum crashcymbala>1*1/128
  s1*713/640 <bassdrum lowfloortom>1*1/128 s1*119/240
}

playbackFive = \fixed c' {
  s1*913/320 <b d' fis' b'>1*373/1920
  <b d' fis' b'>1*119/1920 <b d' fis' b'>1*127/960 <b d' fis' b'>1*167/640 s1*377/960 <b d' fis' b'>1*191/960
  <b d' fis' b'>1*127/1920 <b d' fis' b'>1*41/320 <b d' fis' b'>1*161/640 <b d' fis' b'>1*41/320
  s1*297/640 <b d' fis' b'>1*127/1920 <b d' fis' b'>1*127/960 <b d' fis' b'>1*17/128 s1*25/96 <b d' fis' b'>1*41/320 s1*41/320 <b d' fis' b'>1*41/320
  s1*127/1920 <b d' fis' b'>1*119/1920 <b d' fis' b'>1*41/320 <b d' fis' b'>1*41/320 s1*63727/960
}

playbackSix = \fixed c' {
  s1*40093/1920 <b d'>1*119/1920 <a cis'>1*119/1920
  b1*119/1920 <a cis'>1*59/960 <b d'>1*119/1920 <a cis'>1*119/1920 <fis b>1*59/960 <a cis'>1*119/1920 <b d'>1*119/1920 <a cis'>1*127/1920
  <b fis'>1*119/1920 <a cis'>1*119/1920 <b d'>1*59/960 <a cis'>1*119/1920 <fis b>1*119/1920 <a cis'>1*59/960 <b d'>1*123/320
  <a cis'>1*119/960 <b d'>1*161/320 <b d'>1*119/1920 <a cis'>1*127/1920
  <fis b>1*119/1920 <a cis'>1*119/1920 <b d'>1*59/960 <a cis'>1*1/15 <fis b>1*59/960 <a cis'>1*119/1920 <b d'>1*119/1920 <a cis'>1*119/1920
  <fis b>1*127/1920 <a cis'>1*59/960 <b d'>1*119/1920 <a cis'>1*119/1920 <fis b>1*127/1920 <a cis'>1*119/1920 <e cis'>1*79/640
  <e a'>1*95/384 d1*119/960 <e a>1*949/1920 s1*5759/120
}

playbackSeven = \fixed c' {
  s1*17471/480 b1*79/640 fis'1*119/960 e'1*79/640 d'1*229/1920 b1*95/192
  d'1*79/640 fis'1*373/960 b1*95/192
  fis'1*119/960 fis'1*79/640 e'1*79/640 d'1*119/960 b1*633/640
  e'1*393/640
  fis'1*119/960 e'1*79/640 d'1*79/640 fis'1*95/96
  fis'1*159/160
  fis'1*95/96
  b,1*949/1920
  b,1*157/320 b1*11/192 a1*119/1920 b1*59/960 a1*119/1920
  b1*119/1920 a1*11/192 fis1*119/1920 a1*59/960 b1*119/1920 a1*119/1920 b1*11/192 a1*119/1920
  b1*59/960 a1*119/1920 b1*119/1920 a1*11/192 b1*11/30
  a1*229/1920 b1*311/640 b1*59/960 a1*119/1920 fis1*119/1920 a1*119/1920
  b1*59/960 a1*119/1920 fis1*119/1920 a1*119/1920 b1*59/960 a1*119/1920 fis1*119/1920 a1*59/960
  b1*119/1920 a1*119/1920 fis1*119/1920 a1*59/960 e1*713/1920
  d1*79/640 e1*941/1920
  s1*713/1920 a1*79/640 b1*119/960 d'1*79/640 b1*79/640 a1*229/1920 fis1*95/384 fis1*119/960
  a1*79/640 d1*119/960 b,1*79/640 b,1*229/1920 b,1*79/640 s1*1419/64
}

playbackEightOne = \fixed c' {
  s1*86047/1920 <d fis b>1*373/384
  <d fis>1*311/320
  b1*59/960 a1*119/1920 fis1*119/1920 a1*119/1920
  b1*59/960 a1*119/1920 fis1*119/1920 a1*119/1920 b1*59/960 a1*119/1920 fis1*119/1920 a1*59/960
  b1*119/1920 a1*119/1920 fis1*119/1920 a1*59/960 e1*713/1920
  d1*79/640 e1*941/1920 s1*2897/120
}

playbackEightTwo = \fixed c' {
  s1*3663/80 b1*1391/1920
  b1*95/384 s1*8357/320
}

\score {
  \new StaffGroup <<
    \new Staff \with { instrumentName = "Voice" shortInstrumentName = "V." } {
      \scoreMeter \scoreKey \clef treble
      \tempo 4 = 106
      \partOne
      \bar "|."
    }
    \new Staff \with { instrumentName = "Electric guitar" shortInstrumentName = "E. Gt." } {
      \scoreMeter \scoreKey \clef treble
      <<
        \new Voice { \voiceOne \partTwoOne }
        \new Voice { \voiceTwo \partTwoTwo }
      >>
    }
    \new Staff \with { instrumentName = "Electric bass" shortInstrumentName = "Bass" } {
      \scoreMeter \scoreKey \clef bass
      \partThree
    }
    \new DrumStaff \with { instrumentName = "Drums" shortInstrumentName = "Dr." drumStyleTable = #transcriptionPercussionStyle } {
      \scoreMeter
      <<
        \new DrumVoice { \voiceOne \partFourOne }
        \new DrumVoice { \voiceTwo \partFourTwo }
      >>
    }
    \new Staff \with { instrumentName = "Piano" shortInstrumentName = "Pno." } {
      \scoreMeter \scoreKey \clef treble
      \partFive
    }
    \new Staff \with { instrumentName = "Strings" shortInstrumentName = "Str." } {
      \scoreMeter \scoreKey \clef treble
      \partSix
    }
    \new Staff \with { instrumentName = "Lead guitar" shortInstrumentName = "Lead" } {
      \scoreMeter \scoreKey \clef treble
      \partSeven
    }
    \new Staff \with { instrumentName = "Pad" shortInstrumentName = "Pad" } {
      \scoreMeter \scoreKey \clef treble
      <<
        \new Voice { \voiceOne \partEightOne }
        \new Voice { \voiceTwo \partEightTwo }
      >>
    }
  >>
  \layout {
    indent = 35\mm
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
    \new Staff \with { instrumentName = "Voice" midiInstrument = "choir aahs" } {
      \playbackOne
    }
    \new Staff \with { instrumentName = "Electric guitar" midiInstrument = "electric guitar (jazz)" } {
      <<
        \new Voice { \playbackTwoOne }
        \new Voice { \playbackTwoTwo }
      >>
    }
    \new Staff \with { instrumentName = "Electric bass" midiInstrument = "electric bass (finger)" } {
      \playbackThree
    }
    \new DrumStaff \with { instrumentName = "Drums" midiInstrument = "standard kit" } {
      \playbackFour
    }
    \new Staff \with { instrumentName = "Piano" midiInstrument = "acoustic grand" } {
      \playbackFive
    }
    \new Staff \with { instrumentName = "Strings" midiInstrument = "string ensemble 1" } {
      \playbackSix
    }
    \new Staff \with { instrumentName = "Lead guitar" midiInstrument = "overdriven guitar" } {
      \playbackSeven
    }
    \new Staff \with { instrumentName = "Pad" midiInstrument = "pad 1 (new age)" } {
      <<
        \new Voice { \playbackEightOne }
        \new Voice { \playbackEightTwo }
      >>
    }
  >>
  \midi {
    \tempo 4 = 106
    \context {
      \Score
      midiChannelMapping = #'staff
      midiMinimumVolume = #(/ 100.25 127)
      midiMaximumVolume = #(/ 100.25 127)
    }
  }
}
