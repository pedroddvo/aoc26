s←⊃⊃⎕NGET 'data/day2.txt' 1
x←0⋄{((×⍨≢⍵)⍴'roygbv'){0=≢⍵:⋄d←⍺⍳⊃⍵⋄x+←d⋄(d↓⍺)∇1↓⍵}⍵}s⋄⎕←x-1
