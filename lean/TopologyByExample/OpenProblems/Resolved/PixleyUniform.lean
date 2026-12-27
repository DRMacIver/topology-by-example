/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Pixley
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Uniform

/-!
# The uniform simplicial selection question

The field on the compactification of the sum of cubes satisfies the
uniform simplicial extension condition as well. This gives a negative
answer to TBE-OP-2942 for lower semicontinuous maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped lp
open TopologyByExample.Banach TopologyByExample.Banach.Pixley
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.Pixley

/-- The compact retracts from the example satisfy the uniform
Lefschetz extension condition, including arbitrary weak realizations. -/
theorem equiL_of_retractions {X E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {F : X → Set E}
    (h : ∀ x, Nonempty (ControlledRetraction (F x))) :
    IsUniformlyEquiL (range F) := by
  intro ε hp
  refine ⟨_, ControlledRetraction.tolerance_pos hp, ?_⟩
  rintro _ ⟨x, rfl⟩ V S K hS _ hk hv
  intro subK g hg hm hd
  exact (h x).some.exists_polyhedral_extension hp hS hk hv (g := g) hg hm hd

/-- TBE-OP-2942 fails even on a compact strongly countable-dimensional
domain, with compact absolute extensors as values. -/
theorem not_op2942 : ¬ GutevPixleyParacompactUniformEquiLSelection := by
  intro h
  have := t2_cubes
  obtain ⟨F, hl, hv, hn⟩ := exists_field_cubes
  exact hn (h Cubes ℓ¹(ℕ, ℝ) inferInstance t2_cubes inferInstance F
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hl)
    (fun x ↦ ⟨(hv x).1, (hv x).2.1.isClosed,
      isAeMetric_of_retraction (hv x).2.2.some (hv x).1⟩)
    (equiL_of_retractions (fun x ↦ (hv x).2.2)))

end TopologyByExample.OpenProblems.Solutions.Pixley
