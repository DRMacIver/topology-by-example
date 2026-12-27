/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.ClosedRange
public import TopologyByExample.Theorems.Banach.Operators.Annihilator

/-!
# Dual formulations of the closed range theorem

The range of a bounded operator between real Banach spaces is closed
if and only if the range of the transpose is weak-star closed, or
equivalently if it contains all functionals annihilating the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {T : E →L[ℝ] F}

/-- Closed range is equivalent to weak-star closed range of the transpose. -/
theorem isClosed_range_iff_weakDual_range_transpose :
    IsClosed (range T) ↔ IsClosed (WeakDual.toStrongDual ⁻¹' range (transpose T)) :=
  ⟨isClosed_weakDual_range_transpose, fun h ↦ isClosed_range_iff_transpose.mpr
    (h.preimage NormedSpace.Dual.toWeakDual_continuous)⟩

/-- An operator has closed range iff the image of its transpose is exactly
the annihilator of its kernel. -/
theorem isClosed_range_iff_range_transpose_eq_annihilator :
    IsClosed (range T) ↔ range (transpose T) = {f : StrongDual ℝ E | T.ker ≤ f.ker} := by
  refine ⟨range_transpose_of_isClosed_range, fun h ↦ ?_⟩
  rw [isClosed_range_iff_weakDual_range_transpose, h]
  exact isClosed_weakDual_annihilator T.ker

/-- Closed range is equivalent to the existence of a continuous factorization
through the operator for each continuous functional vanishing on the kernel. -/
theorem isClosed_range_iff_exists_comp_eq :
    IsClosed (range T) ↔ ∀ f : StrongDual ℝ E, T.ker ≤ f.ker →
      ∃ g : StrongDual ℝ F, g.comp T = f := by
  rw [isClosed_range_iff_range_transpose_eq_annihilator]
  constructor
  · intro h f hf
    change f ∈ range (transpose T)
    rw [h]
    exact hf
  intro h
  refine Subset.antisymm ?_ (fun f hf ↦ h f hf)
  rintro _ ⟨g, rfl⟩ x hx
  change g (T x) = 0
  rw [show T x = 0 from hx, map_zero]

end TopologyByExample.Banach
