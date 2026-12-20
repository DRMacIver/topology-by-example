/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Basic
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# Cardinality of the lift space

The labels at the countably many possible addresses determine a tree, and
there are as many possible trees as there are choices of a root ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.LiftHull

private abbrev Label := Height × ℝ × Option (Ultrafilter ℕ)

private def labels : Point → List ℕ → Label
  | .leaf q t, _ => (q, t, none)
  | .node q t _ g, [] => (q, t, some g)
  | .node _ _ u _, n :: ns => labels (u n) ns

private theorem labels_injective : Function.Injective labels := by
  intro x
  induction x with
  | leaf q t =>
    rintro (⟨q', t'⟩ | ⟨q', t', u', g'⟩) h <;> simpa [labels] using congrFun h []
  | node q t u g ih =>
    rintro (⟨q', t'⟩ | ⟨q', t', u', g'⟩) h
    · simpa [labels] using congrFun h []
    have he := congrFun h []
    simp only [labels, Prod.mk.injEq, Option.some.injEq] at he
    rcases he with ⟨rfl, rfl, rfl⟩
    have hu : u = u' := funext fun n ↦ ih n <| funext fun ns ↦ congrFun h (n :: ns)
    rw [hu]

private theorem mk_label_le : #Label ≤ 2 ^ 𝔠 := by
  have h : ℵ₀ ≤ 2 ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
  have hmul {a b : Cardinal} (ha : a ≤ 2 ^ 𝔠) (hb : b ≤ 2 ^ 𝔠) : a * b ≤ 2 ^ 𝔠 :=
    (mul_le_mul' ha hb).trans_eq (mul_eq_self h)
  simp only [Label, mk_prod, lift_id, mk_real, mk_option, mk_ultrafilter_of_infinite,
    mk_nat, two_power_aleph0, add_one_eq h]
  exact hmul (mk_le_aleph0_iff.mpr inferInstance |>.trans h) (hmul (cantor _).le le_rfl)

/-- The lift space has cardinality equal to the cardinality of the power set of the reals. -/
theorem cardinality : #Point = 2 ^ 𝔠 := by
  apply le_antisymm
  · refine (mk_le_of_injective labels_injective).trans ?_
    rw [← power_def, mk_eq_aleph0 (List ℕ)]
    exact (power_le_power_right mk_label_le).trans_eq (by rw [← power_mul, continuum_mul_aleph0])
  · obtain ⟨q, _⟩ := exists_height_between (le_refl 0) (le_refl 1) zero_lt_one
    have hi : Function.Injective (Point.node q 0 fun _ ↦ .leaf q 0) :=
      fun _ _ h ↦ (Point.node.inj h).2.2.2
    simpa only [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] using mk_le_of_injective hi

end TopologyByExample.LiftHull
