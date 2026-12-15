import Target

/-!
The witness is the coloring of the residues modulo 24 of Conlon, Jungić and Radoičić
(On the existence of rainbow 4-term arithmetic progressions, Section 3). Each color is used six
times, and all pairs of a start and a nonzero difference are checked by kernel computation.
-/

/-- The colors of 0, 1, ..., 23 in the published coloring. -/
def cjrColors : List (Fin 4) :=
  [3, 1, 3, 0, 3, 2, 0, 2, 1, 0, 1, 3, 1, 2, 3, 2, 0, 3, 0, 1, 0, 2, 1, 2]

/-- The published coloring, extended by one color outside the representatives. -/
def cjrColoring (x : ℕ) : Fin 4 := cjrColors.getD x 0

/-- Some two of the four terms starting at `a` with difference `d` share a color. -/
def cjrRepeats (a d : ℕ) : Bool :=
  let t (i : ℕ) : Fin 4 := cjrColoring ((a + i * d) % 24)
  t 0 == t 1 || t 0 == t 2 || t 0 == t 3 || t 1 == t 2 || t 1 == t 3 || t 2 == t 3

theorem cjr_class_card : ∀ b : Fin 4,
    ((Finset.range (4 * 6)).filter (fun x => cjrColoring x = b)).card = 6 := by
  decide +kernel

theorem cjr_repeats : ∀ a d : Fin 24, d.val = 0 ∨ cjrRepeats a.val d.val = true := by
  decide +kernel

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨6, by decide, cjrColoring, cjr_class_card, ?_⟩
  rintro ⟨a, d, ha, hd0, hd, h⟩
  have key : cjrRepeats a d = true :=
    (cjr_repeats ⟨a, ha⟩ ⟨d, hd⟩).resolve_left (Nat.pos_iff_ne_zero.mp hd0)
  simp only [cjrRepeats, Bool.or_eq_true, beq_iff_eq] at key
  rcases key with ((((h1 | h1) | h1) | h1) | h1) | h1
  · exact h 0 1 (by decide) (by decide) h1
  · exact h 0 2 (by decide) (by decide) h1
  · exact h 0 3 (by decide) (by decide) h1
  · exact h 1 2 (by decide) (by decide) h1
  · exact h 1 3 (by decide) (by decide) h1
  · exact h 2 3 (by decide) (by decide) h1
