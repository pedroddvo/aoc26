def waypoint := "roygbvroygbv"
def s := "roygbv"

def day1_run (prog : String) :=
  0
where
  def next (i : Nat) (p : i < waypoint.length) (w : Char) : Nat :=
    waypoint |>.sliceFrom ⟨i, by simp⟩|>.find? w |>.get! |>.offset.byteIdx


#eval day1_run s
