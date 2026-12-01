import Std.Data.TreeMap

def day1_run (cmp : Nat → Nat → Bool) : IO Nat := do
  return (← IO.FS.readFile "data/Day1.txt")
    |>.split '\n'
    |>.fold (fun acc s =>
      acc.alter s.toNat! (Option.some $ ·.getD 0 + 1)
    ) ({} : Std.TreeMap Nat Nat)
    |>.toList
    |>.mergeSort (fun (a1, b1) (a2, b2) => cmp b1 b2)
    |>.map Prod.fst
    |>.take 3
    |>.prod

def main : IO Unit := do
  IO.println (← day1_run (fun x y => y ≤ x))
  IO.println (← day1_run (fun x y => x ≤ y))
