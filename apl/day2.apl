s←⊃⊃⎕NGET 'data/day2.txt' 1
dup←{1↓(×⍨≢⍵)⍴'roygbv'}
run←{x←0⋄(dup{0=≢⍵:x⋄d←⍺⍳⊃⍵⋄x+←d⋄(d↓⍺)∇1↓⍵}⊢)⍵}
rearrange←{o←⍵⋄(dup ⍵){⍵≥≢o:o⋄t←(⍵-1)↓o⋄d←⍺⍳t⋄i←1-⍨⍵+d⍳m←⌈/d⋄o[⍵ i]←o[i ⍵]⋄(m↓⍺)∇(1+⍵)}1}
⎕←run s
⎕←run (rearrange s)
