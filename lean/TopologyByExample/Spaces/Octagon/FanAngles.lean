/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Page

/-!
# Angular data for the link of a core circle

Over a sufficiently short arc we may choose one root of each position.
Number the other roots by successive signed steps. Travelling across
the central band advances exactly one step in this numbering.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Page

variable (b : Bool) (i : Fin 3)

/-- Spokes at the indicated core. -/
abbrev Root := Fin (mult b i)

/-- The next spoke, wrapping after the last. -/
def advance (j : Root b i) : Root b i := ⟨(j.val + 1) % mult b i, Nat.mod_lt _ (mult_pos b i)⟩

theorem advance_val (j : Root b i) : (advance b i j).val = j.val + 1 ∨
    (advance b i j).val = 0 ∧ j.val + 1 = mult b i := by
  rcases lt_or_eq_of_le (show j.val + 1 ≤ mult b i from j.isLt) with h | h
  · exact Or.inl (Nat.mod_eq_of_lt h)
  exact Or.inr ⟨show (j.val + 1) % mult b i = 0 by rw [h, Nat.mod_self], h⟩

/-- Three sectors per spoke. -/
def cycle : Numbering (Root b i × Fin 3) where
  count := mult b i * 3
  pos := Nat.mul_pos (mult_pos b i) (by decide)
  index := finProdFinEquiv
  next l := if l.2 = 2 then (advance b i l.1, 0) else (l.1, l.2 + 1)
  step := by
    revert b i
    decide

/-- Offset measured from the chosen root on an arc. -/
def shift (j : Root b i) (s : I) : Turn :=
  step (mult b i) (twist i) j.val + step (mult b i) (twist i) s.val

theorem shift_advance (j : Root b i) : shift b i j 1 = shift b i (advance b i j) 0 := by
  have h : step (mult b i) (twist i) (mult b i) = 0 := by
    have hn : ((mult b i : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (mult_pos b i).ne'
    simp [step, mul_div_cancel_right₀ _ hn]
  simp only [shift, show (0 : I).val = 0 from rfl, show (1 : I).val = 1 from rfl, step_zero,
    add_zero, ← step_add, ← Nat.cast_add_one]
  rcases advance_val b i j with he | ⟨he, he'⟩
  · rw [he]
  rw [he, he', h, Nat.cast_zero, step_zero]

theorem shift_inj (s : I) : Injective fun j ↦ shift b i j s :=
  fun _ _ he ↦ step_injective (twist_sign i) (add_right_cancel he)

theorem wind_shift (j : Root b i) (s : I) :
    wind (mult b i) (shift b i j s) = turnPath (twist i) s := by
  rw [shift, wind_add, wind_step_nat (mult_pos b i), zero_add, wind_step (mult_pos b i)]
  rfl

theorem shift_onto (s : I) (y x : Turn)
    (hx : wind (mult b i) x + turnPath (twist i) s = wind (mult b i) y) :
    ∃ j, y - shift b i j s = x := by
  obtain ⟨j, hj⟩ := step_surjective (mult_pos b i) (twist_sign i)
    (y - x - step (mult b i) (twist i) s.val) (by
      rw [wind_sub, wind_sub, ← hx, wind_step (mult_pos b i), add_sub_cancel_left, turnPath_apply,
        sub_self])
  exact ⟨j, by rw [shift, hj, sub_add_cancel, sub_sub_cancel]⟩

theorem arc (y : Turn) : ∃ (K : Set Turn) (x : K), IsCompact K ∧ x.val ∈ interior K ∧
    wind (mult b i) x.val = y ∧ InjOn (wind (mult b i)) K := by
  obtain ⟨a, rfl⟩ := wind_surjective (mult_pos b i) y
  obtain ⟨U, ho, ha, hi⟩ := (wind_cover (mult_pos b i)).isLocalHomeomorph.isLocallyInjective a
  obtain ⟨K, hc, hx, hK⟩ := exists_compact_subset ho ha
  exact ⟨K, ⟨a, interior_subset hx⟩, hc, hx, rfl, hi.mono hK⟩

end TopologyByExample.CWOctagon.Page
