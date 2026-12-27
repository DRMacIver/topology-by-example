/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Block

/-!
# The reflection on one block

Taking absolute values in every coordinate identifies a thread precisely
with its reflected thread. A sign at any later stage determines the same
choice of sign at every earlier one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

/-- Reflection of every coordinate in the centre. -/
def twin (x : Block) : Block :=
  ⟨fun i ↦ flip (coord i x), fun i ↦ by
    change wave (frequency i) (flip (coord (i + 1) x)) = flip (coord i x)
    rw [wave_flip]
    exact congrArg _ (x.property i)⟩

@[simp] theorem coord_twin (n : ℕ) (x : Block) : coord n (twin x) = flip (coord n x) := rfl

@[simp] theorem twin_twin (x : Block) : twin (twin x) = x :=
  Subtype.ext (funext fun i ↦ flip_flip (coord i x))

theorem twin_fixed {x : Block} : twin x = x ↔ x = zero := by
  constructor
  · intro he
    apply Subtype.ext
    funext i
    exact flip_fixed.mp (congrArg (coord i) he)
  · rintro rfl
    exact Subtype.ext (funext fun _ ↦ flip_fixed.mpr rfl)

/-- The absolute-value coordinates of a block. -/
def view (x : Block) (i : ℕ) : ℝ := |(coord i x).val|

@[fun_prop] theorem continuous_view : Continuous view :=
  continuous_pi fun i ↦ (continuous_subtypeVal.comp (coord i).continuous).abs

@[simp] theorem view_twin (x : Block) : view (twin x) = view x := funext fun _ ↦ abs_neg _

private theorem coord_eq_of_le {n k : ℕ} (h : k ≤ n) {x y : Block}
    (he : coord n x = coord n y) : coord k x = coord k y := by
  rw [← composite_coord h x, ← composite_coord h y, he]

theorem view_eq {x y : Block} : view y = view x ↔ y = x ∨ y = twin x := by
  constructor
  · intro he
    by_contra! h
    have witness (a b : Block) (hne : a ≠ b) : ∃ i, coord i a ≠ coord i b := by
      by_contra! hn
      exact hne (Subtype.ext (funext hn))
    obtain ⟨i, hi⟩ := witness _ _ h.1
    obtain ⟨j, hj⟩ := witness _ _ h.2
    rcases abs_eq_abs.mp (congrFun he (max i j)) with h | h
    · exact hi (coord_eq_of_le (le_max_left _ _) (Subtype.ext h))
    · exact hj (coord_eq_of_le (le_max_right _ _) (Subtype.ext h))
  · rintro (rfl | rfl)
    · rfl
    · exact view_twin _

theorem view_zero {x : Block} : view x = view zero ↔ x = zero := by
  rw [view_eq, twin_fixed.mpr rfl, or_self]

end TopologyByExample.Krzempek
