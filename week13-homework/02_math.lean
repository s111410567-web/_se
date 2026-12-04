
-- 自然數加法交換律
theorem add_comm_example (a b : Nat) :
    a + b = b + a := by
  exact Nat.add_comm a b

-- 自然數加法結合律
theorem add_assoc_example (a b c : Nat) :
    (a + b) + c = a + (b + c) := by
  exact Nat.add_assoc a b c

-- 加法單位元素
theorem add_zero_example (a : Nat) :
    a + 0 = a := by
  rfl

-- 使用數學歸納法證明 0 + n = n
theorem zero_add_induction (n : Nat) :
    0 + n = n := by
  induction n with
  | zero =>
    rfl
  | succ n ih =>
    calc
      0 + Nat.succ n = Nat.succ (0 + n) := rfl
      _ = Nat.succ n := by rw [ih]
