/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowSide
import Mathlib.Algebra.Order.Ring.GeomSum

/-!
# Fixed points of arbitrary self-maps of blow-ups

On the blow-up of a rational homology sphere the side projection carries
each even generator onto the corresponding projective generator.
Consequently the trace in degree two determines every Lefschetz number
and the fixed-point property follows in real dimensions divisible by four.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BlowUp

open LocalModels

variable {M : Type} [TopologicalSpace M] [CompactSpace M] [T2Space M] {m : ℕ}
  (b : Ball M (m + 1)) [PathConnectedSpace (Space b)]
  (hM : ∀ x : M, At x (Fin (2 * (m + 1)) → ℝ))
  (h : ProjectiveHomology ℚ (Space b) (m + 1))

include hM h

/-- The even classes of projective space are all in the image of the
side projection. -/
theorem side_rational (k : ℕ) (hk : 1 ≤ k) (he : k ≤ m + 1) :
    Function.Surjective (singularHomologyMap ℚ (side b) (2 * k)) := by
  obtain ⟨e⟩ := h.generator _ (ProjectiveHomology.mem.mpr ⟨m + 1, by omega, le_rfl, rfl⟩)
  have := e.toEquiv.nontrivial
  exact side_surjective b hM ℚ k hk he

/-- The Lefschetz number of any self-map of a blow-up with rational
projective homology is the projective geometric sum. -/
theorem number (f : C(Space b, Space b)) :
    Lefschetz.number f = ∑ k ∈ Finset.range (m + 2), ComplexPlane.tr f 2 ^ k :=
  CP.number_of_map (side b) (side_rational b hM h)
    (ProjectiveHomology.one h) (ProjectiveHomology.zero h) f

/-- In real dimension divisible by four all these numbers are positive. -/
theorem number_pos (hm : Odd m) (f : C(Space b, Space b)) : 0 < Lefschetz.number f := by
  rw [number b hM h]
  exact (hm.add_even (show Even 2 by decide)).geom_sum_pos

omit h in
/-- Blowing up a rational homology sphere of dimension divisible by four
gives the fixed-point property for all continuous self-maps whenever the
blow-up carries a CW structure. -/
theorem fixed_all (hm : Odd m) [CWComplexSpace (Space b)]
    (hv : ∀ j, 1 ≤ j → j ≠ 2 * (m + 1) → Subsingleton (SingularHomology ℚ M j))
    (ht : Module.finrank ℚ (SingularHomology ℚ M (2 * (m + 1))) = 1) :
    FixedPointProperty (Space b) := by
  have h := projective_of_ranks b hv ht
  exact ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ (number_pos b hM h hm _).ne'⟩

end TopologyByExample.BlowUp
