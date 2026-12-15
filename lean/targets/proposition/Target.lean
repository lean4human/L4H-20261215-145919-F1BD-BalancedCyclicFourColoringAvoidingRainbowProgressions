import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Data.Nat.Prime.Basic

def gardenRainbow478 (n : ℕ) (c : ℕ → Fin 4) : Prop :=
  ∃ a d : ℕ, a < n ∧ 0 < d ∧ d < n ∧
    ∀ i j : ℕ, i < j → j < 4 →
      c ((a + i * d) % n) ≠ c ((a + j * d) % n)

def wishpool_target_prop : Prop :=
  ∃ m : ℕ, 0 < m ∧ ∃ c : ℕ → Fin 4,
    (∀ b : Fin 4, ((Finset.range (4 * m)).filter (fun x => c x = b)).card = m) ∧
    ¬ gardenRainbow478 (4 * m) c
