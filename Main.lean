import Aoc26.Day1

def main : IO Unit := do
  IO.println (← day1_run (fun x y => y ≤ x))
  IO.println (← day1_run (fun x y => x ≤ y))
