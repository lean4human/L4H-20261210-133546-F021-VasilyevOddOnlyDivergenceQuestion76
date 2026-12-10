import Mathlib

open scoped Function

/-- The set of positive odd integers, represented inside the natural numbers. -/
def VasilyevQuestion76.O : Set ℕ := {x | 0 < x ∧ x % 2 = 1}

/-- The up step, the ceiling of three halves of the input. -/
def VasilyevQuestion76.U (x : ℕ) : ℕ := (3 * x + 1) / 2

/-- The down step, the ceiling of half of the input. -/
def VasilyevQuestion76.D (x : ℕ) : ℕ := (x + 1) / 2

/-- The map specified by the set of up steps. -/
noncomputable def VasilyevQuestion76.T (S : Set ℕ) (x : ℕ) : ℕ := by
  classical
  exact if x ∈ S then VasilyevQuestion76.U x else VasilyevQuestion76.D x

/-- The proposition asked in Question 7.6 of arXiv:2611.20344v2. -/
def wishpool_target_prop : Prop :=
  ∃ S : Set ℕ, S ⊆ VasilyevQuestion76.O ∧
    ∃ x₀ : ℕ, 0 < x₀ ∧
      Filter.Tendsto (fun n : ℕ => (VasilyevQuestion76.T S)^[n] x₀)
        Filter.atTop Filter.atTop
