-- OR 交換律
theorem or_comm_example (A B : Prop) :
    A ∨ B → B ∨ A := by
  intro h
  cases h with
  | inl ha => exact Or.inr ha
  | inr hb => exact Or.inl hb